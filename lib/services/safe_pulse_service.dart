import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server/gmail.dart';
import 'package:url_launcher/url_launcher.dart';
import 'notification_service.dart';

/// SafePulse service - Firebase-backed check-in + real email alerts
/// Emails are sent from a configured Gmail account via SMTP.
class SafePulseService {
  // Gmail SMTP credentials (sender account)
  // IMPORTANT: Never share these publicly. Consider moving to Firebase Cloud Functions later.
  static const String _senderEmail = 'adityakrsingh341@gmail.com';
  static const String _senderAppPassword = 'vkmepizwiarjmrpw';
  static const String _senderName = 'Seva SafePulse';

  // Fast2SMS API key for real SMS to Indian numbers.
  // To enable: sign up at https://www.fast2sms.com (free tier ~50 SMS/day),
  //eyIqd3uNwxczjnOXDmAsHi7W2KY85RlfS1BtFr0PhEGkbgCaMp2qPFtkXBlp8vj6M74YiQufRsxgDrLW
  // If left empty, only email alerts are sent.
  static const String _fast2smsApiKey =
      'eyIqd3uNwxczjnOXDmAsHi7W2KY85RlfS1BtFr0PhEGkbgCaMp2qPFtkXBlp8vj6M74YiQufRsxgDrLW';

  static final _db = FirebaseFirestore.instance;

  // ─── Setup ───
  static Future<void> saveEmergencyContact({
    required String userName,
    required String contactName,
    required String email,
    required String phone,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('Not signed in');

    await _db.collection('safepulse').doc(uid).set({
      'uid': uid,
      'userName': userName,
      'contactName': contactName,
      'contactEmail': email,
      'contactPhone': phone,
      'setupDone': true,
      'lastCheckin': FieldValue.serverTimestamp(),
      'alertSent': false,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  static Future<bool> isSetupDone() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return false;
    final doc = await _db.collection('safepulse').doc(uid).get();
    return doc.exists && (doc.data()?['setupDone'] == true);
  }

  static Future<Map<String, String>> getContact() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return {};
    final doc = await _db.collection('safepulse').doc(uid).get();
    final data = doc.data();
    if (data == null) return {};
    return {
      'userName': data['userName']?.toString() ?? '',
      'contactName': data['contactName']?.toString() ?? '',
      'email': data['contactEmail']?.toString() ?? '',
      'phone': data['contactPhone']?.toString() ?? '',
    };
  }

  // ─── Check-in ───
  static Future<void> checkIn() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('Not signed in');
    await _db.collection('safepulse').doc(uid).set({
      'lastCheckin': FieldValue.serverTimestamp(),
      'alertSent': false,
      'reminded24h': false,
      'uid': uid,
    }, SetOptions(merge: true));
  }

  static Future<DateTime?> getLastCheckin() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    final doc = await _db.collection('safepulse').doc(uid).get();
    final ts = doc.data()?['lastCheckin'];
    if (ts is Timestamp) return ts.toDate();
    return null;
  }

  static Future<bool> hasCheckedInToday() async {
    final last = await getLastCheckin();
    if (last == null) return false;
    return DateTime.now().difference(last).inHours < 24;
  }

  static Future<int> hoursSinceCheckin() async {
    final last = await getLastCheckin();
    if (last == null) return 9999;
    return DateTime.now().difference(last).inHours;
  }

  /// Check if user missed 48hr check-in and send alert.
  /// Also fires phone notifications at 24hr (reminder) and 48hr (emergency).
  static Future<bool> checkAndAlertIfMissed() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return false;

    final doc = await _db.collection('safepulse').doc(uid).get();
    final data = doc.data();
    if (data == null || data['setupDone'] != true) return false;

    final last = data['lastCheckin'];
    if (last is! Timestamp) return false;

    final hoursSince = DateTime.now().difference(last.toDate()).inHours;
    final alreadyAlerted = data['alertSent'] == true;
    final reminded24h = data['reminded24h'] == true;

    // 24-hour reminder (notification only, no email yet)
    if (hoursSince >= 24 && hoursSince < 48 && !reminded24h) {
      try {
        await NotificationService.show24HourReminder();
      } catch (_) {}
      await _db.collection('safepulse').doc(uid).update({
        'reminded24h': true,
        'reminded24hAt': FieldValue.serverTimestamp(),
      });
    }

    // 48-hour emergency alert (notification + real email)
    if (hoursSince >= 48 && !alreadyAlerted) {
      try {
        await NotificationService.show48HourAlert();
      } catch (_) {}
      await _sendEmailAlert(data);
      await _db.collection('safepulse').doc(uid).update({
        'alertSent': true,
        'alertSentAt': FieldValue.serverTimestamp(),
      });
      return true;
    }
    return false;
  }

  /// Manually trigger a test alert
  static Future<void> triggerTestAlert() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('Not signed in');
    final doc = await _db.collection('safepulse').doc(uid).get();
    final data = doc.data();
    if (data == null) throw Exception('SafePulse not set up');
    await _sendEmailAlert(data);
  }

  /// Send email via Gmail SMTP
  static Future<void> _sendEmailAlert(Map<String, dynamic> data) async {
    final userName = data['userName']?.toString() ?? 'A Seva user';
    final contactName = data['contactName']?.toString() ?? 'there';
    final contactEmail = data['contactEmail']?.toString() ?? '';
    final contactPhone = data['contactPhone']?.toString() ?? '';

    if (contactEmail.isEmpty) {
      throw Exception('No emergency contact email set');
    }

    final smtpServer = gmail(_senderEmail, _senderAppPassword);

    final message = Message()
      ..from = Address(_senderEmail, _senderName)
      ..recipients.add(contactEmail)
      ..subject = '⚠️ SafePulse Alert - Please check on $userName'
      ..html =
          '''
<div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
  <div style="background: linear-gradient(135deg, #E74C3C, #E67E22); padding: 24px; border-radius: 12px 12px 0 0;">
    <h1 style="color: white; margin: 0; font-size: 22px;">⚠️ SafePulse Emergency Alert</h1>
  </div>
  <div style="background: #fff; padding: 24px; border: 1px solid #ddd; border-top: none; border-radius: 0 0 12px 12px;">
    <p style="font-size: 16px; color: #333;">Hi <b>$contactName</b>,</p>
    <p style="font-size: 15px; color: #444; line-height: 1.6;">
      This is an automated alert from the <b>Seva SafePulse</b> feature.
    </p>
    <div style="background: #FDEDEC; border-left: 4px solid #E74C3C; padding: 14px; margin: 18px 0; border-radius: 6px;">
      <p style="margin: 0; color: #C0392B; font-size: 15px;">
        <b>$userName</b> has not checked in on SafePulse for over <b>48 hours</b>.
      </p>
    </div>
    <p style="font-size: 15px; color: #444; line-height: 1.6;">
      They chose you as their emergency contact because they live alone. Please reach out to them immediately to make sure they are safe and well.
    </p>
    <p style="font-size: 14px; color: #555;">
      ${contactPhone.isNotEmpty ? 'Their phone number on record: <b>$contactPhone</b>' : ''}
    </p>
    <hr style="border: none; border-top: 1px solid #eee; margin: 24px 0;">
    <p style="font-size: 12px; color: #888;">
      This alert was sent automatically by the Seva health app. If you received this in error, $userName can reset their SafePulse status by opening the app.
    </p>
  </div>
</div>
      '''
      ..text =
          'SafePulse Alert: $userName has not checked in for 48+ hours. '
          'Please check on them. ${contactPhone.isNotEmpty ? "Phone: $contactPhone. " : ""}'
          'This is an automated alert from the Seva app.';

    try {
      await send(message, smtpServer);
    } catch (e) {
      // If email fails, fall back to opening device email client as backup
      final subject = Uri.encodeComponent(
        '⚠️ SafePulse Alert - Please check on $userName',
      );
      final body = Uri.encodeComponent(
        'SafePulse Alert: $userName has not checked in for 48+ hours. Please contact them.',
      );
      final mailtoUri = Uri.parse(
        'mailto:$contactEmail?subject=$subject&body=$body',
      );
      try {
        await launchUrl(mailtoUri);
      } catch (_) {}
    }

    // Also fire an SMS to the emergency contact's phone (if configured)
    if (contactPhone.isNotEmpty) {
      await _sendSmsAlert(
        userName: userName,
        contactName: contactName,
        contactPhone: contactPhone,
      );
    }
  }

  /// Send real SMS via Fast2SMS (free tier for India) if API key is configured.
  /// Falls back to opening device SMS app pre-filled if no API key.
  static Future<void> _sendSmsAlert({
    required String userName,
    required String contactName,
    required String contactPhone,
  }) async {
    final smsBody =
        'SAFEPULSE ALERT: Hi $contactName, $userName has not checked in on Seva for over 48 hours. Please call them immediately to make sure they are safe. - Seva App';

    // Clean phone number: keep digits only, ensure 10 digit Indian number
    final cleanPhone = contactPhone.replaceAll(RegExp(r'[^0-9]'), '');
    final phone10 = cleanPhone.length >= 10
        ? cleanPhone.substring(cleanPhone.length - 10)
        : cleanPhone;

    if (_fast2smsApiKey.isNotEmpty) {
      // Real automated SMS via Fast2SMS API
      try {
        final url = Uri.parse('https://www.fast2sms.com/dev/bulkV2');
        final response = await http.post(
          url,
          headers: {
            'authorization': _fast2smsApiKey,
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'route': 'q',
            'message': smsBody,
            'language': 'english',
            'numbers': phone10,
          }),
        );
        if (response.statusCode == 200) {
          print('SMS sent successfully via Fast2SMS');
          return;
        } else {
          print('Fast2SMS error: ${response.statusCode} ${response.body}');
        }
      } catch (e) {
        print('Fast2SMS exception: $e');
      }
    }

    // Fallback: open device SMS app pre-filled (requires user to tap send)
    try {
      final smsUri = Uri.parse(
        'sms:$phone10?body=${Uri.encodeComponent(smsBody)}',
      );
      await launchUrl(smsUri);
    } catch (_) {}
  }
}
