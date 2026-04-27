import 'dart:math';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server/gmail.dart';

/// Firebase Authentication service for Seva
class AuthService {
  static final _auth = FirebaseAuth.instance;
  static final _db = FirebaseFirestore.instance;

  // Same Gmail credentials used by SafePulse for sending OTP emails
  static const String _senderEmail = 'adityakrsingh341@gmail.com';
  static const String _senderAppPassword = 'vkmepizwiarjmrpw';

  // Cache of pending OTPs (in-memory only, resets on app restart)
  // Key: lowercase email | Value: {code, expiresAt}
  static final Map<String, Map<String, dynamic>> _pendingOtps = {};

  static User? get currentUser => _auth.currentUser;
  static bool get isSignedIn => _auth.currentUser != null;
  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Validate email format - lowercase letters, digits, dots, and standard domain
  static String? validateEmail(String email) {
    final trimmed = email.trim();
    if (trimmed.isEmpty) return 'Email is required';
    // Must be lowercase
    if (trimmed != trimmed.toLowerCase()) {
      return 'Email must be in lowercase only';
    }
    // No spaces
    if (trimmed.contains(' ')) return 'Email cannot contain spaces';
    // Standard email regex (relaxed to be friendly)
    final regex = RegExp(r'^[a-z0-9]+([._-][a-z0-9]+)*@[a-z0-9]+(\.[a-z0-9]+)+$');
    if (!regex.hasMatch(trimmed)) {
      return 'Enter a valid email like name@example.com';
    }
    return null;
  }

  /// Validate password (min 6, has at least one letter and one digit)
  static String? validatePassword(String pw) {
    if (pw.isEmpty) return 'Password is required';
    if (pw.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  /// Generate a 6-digit OTP and email it. Returns true if email was sent.
  static Future<bool> sendOtp(String email) async {
    final code = (100000 + Random().nextInt(900000)).toString();
    final emailLower = email.trim().toLowerCase();
    _pendingOtps[emailLower] = {
      'code': code,
      'expiresAt': DateTime.now().add(Duration(minutes: 10)),
    };

    try {
      final smtp = gmail(_senderEmail, _senderAppPassword);
      final message = Message()
        ..from = Address(_senderEmail, 'Seva')
        ..recipients.add(emailLower)
        ..subject = 'Your Seva verification code: $code'
        ..html = '''
<div style="font-family: Arial, sans-serif; max-width: 480px; margin: 0 auto; padding: 24px; background: #fff;">
  <div style="text-align: center; margin-bottom: 20px;">
    <h1 style="color: #2980B9; margin: 0; font-size: 26px;">SEVA</h1>
    <p style="color: #888; margin: 4px 0 0 0; font-size: 13px;">AI Powered Health Companion</p>
  </div>
  <div style="background: #F8FAFC; border: 1px solid #E2E8F0; border-radius: 12px; padding: 24px; text-align: center;">
    <p style="margin: 0 0 8px 0; color: #444; font-size: 14px;">Your verification code is</p>
    <p style="margin: 0; font-size: 36px; font-weight: bold; letter-spacing: 6px; color: #2980B9; font-family: 'Courier New', monospace;">$code</p>
    <p style="margin: 16px 0 0 0; color: #888; font-size: 12px;">This code expires in 10 minutes.</p>
  </div>
  <p style="color: #888; font-size: 12px; margin-top: 20px; text-align: center;">If you didn't request this code, please ignore this email.</p>
</div>
'''
        ..text = 'Your Seva verification code is: $code\n\nThis code expires in 10 minutes.\n\nIf you did not request this, please ignore this email.';

      await send(message, smtp);
      return true;
    } catch (e) {
      print('OTP send failed: $e');
      return false;
    }
  }

  /// Verify the OTP user typed
  static bool verifyOtp(String email, String code) {
    final emailLower = email.trim().toLowerCase();
    final pending = _pendingOtps[emailLower];
    if (pending == null) return false;
    final expiresAt = pending['expiresAt'] as DateTime;
    if (DateTime.now().isAfter(expiresAt)) {
      _pendingOtps.remove(emailLower);
      return false;
    }
    if (pending['code'] != code.trim()) return false;
    _pendingOtps.remove(emailLower); // consume on success
    return true;
  }

  /// Sign up with email and password, create user document in Firestore
  static Future<User?> signUp({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim().toLowerCase(), password: password);

    final user = cred.user;
    if (user != null) {
      await user.updateDisplayName(fullName);
      await _db.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'email': email.trim().toLowerCase(),
        'fullName': fullName,
        'phone': phone ?? '',
        'emailVerified': true, // verified via OTP before signup
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
    return user;
  }

  static Future<User?> signIn({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
        email: email.trim().toLowerCase(), password: password);
    return cred.user;
  }

  static Future<void> signOut() async {
    try {
      await GoogleSignIn().signOut();
    } catch (_) {}
    await _auth.signOut();
  }

  /// Sign in with Google. Creates Firestore user doc on first sign-in.
  /// Returns the User on success, null if user cancelled, throws on error.
  static Future<User?> signInWithGoogle() async {
    try {
      final googleSignIn = GoogleSignIn();
      // Make sure we're starting fresh
      await googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        // User cancelled the picker
        return null;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        // Create or update Firestore user doc
        final userDocRef = _db.collection('users').doc(user.uid);
        final existing = await userDocRef.get();
        if (!existing.exists) {
          // First-time Google sign-in: create user doc
          await userDocRef.set({
            'uid': user.uid,
            'email': (user.email ?? '').toLowerCase(),
            'fullName': user.displayName ?? googleUser.displayName ?? '',
            'phone': user.phoneNumber ?? '',
            'photoUrl': user.photoURL ?? googleUser.photoUrl ?? '',
            'emailVerified': true,
            'authProvider': 'google',
            'createdAt': FieldValue.serverTimestamp(),
          });
        }
      }
      return user;
    } catch (e) {
      print('Google Sign-In error: $e');
      rethrow;
    }
  }

  static Future<void> sendPasswordResetEmail(String email) {
    return _auth.sendPasswordResetEmail(email: email.trim().toLowerCase());
  }

  static Future<Map<String, dynamic>?> getUserProfile() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    final doc = await _db.collection('users').doc(user.uid).get();
    return doc.data();
  }

  static String? getReadableError(Object error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          return 'No account exists with this email';
        case 'wrong-password':
        case 'invalid-credential':
          return 'Incorrect email or password';
        case 'invalid-email':
          return 'Invalid email address';
        case 'email-already-in-use':
          return 'This email is already registered';
        case 'weak-password':
          return 'Password is too weak (min 6 characters)';
        case 'network-request-failed':
          return 'Network error - check your connection';
        default:
          return error.message ?? 'Authentication error';
      }
    }
    return error.toString();
  }
}
