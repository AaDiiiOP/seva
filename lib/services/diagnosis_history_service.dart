import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Service to track and retrieve AI symptom diagnosis results for the user
class DiagnosisHistoryService {
  static final _db = FirebaseFirestore.instance;

  /// Save a diagnosis result after Gemini returns it
  static Future<void> saveDiagnosis({
    required String symptoms,
    required Map<String, dynamic> result,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    // Extract the main suggestions to show on home
    final List<dynamic> diagnoses = result['probabilisticDiagnosis'] ?? [];
    final List<dynamic> remedies = result['homeRemedies'] ?? [];
    final String specialist = result['specialistNeeded']?.toString() ?? '';

    await _db
        .collection('users')
        .doc(user.uid)
        .collection('diagnoses')
        .add({
      'symptoms': symptoms,
      'topCondition': diagnoses.isNotEmpty
          ? diagnoses[0]['condition']?.toString() ?? ''
          : '',
      'topConditionProb': diagnoses.isNotEmpty
          ? (diagnoses[0]['probability'] ?? 0)
          : 0,
      'specialist': specialist,
      'remedies': remedies.map((r) => r.toString()).take(3).toList(),
      'urgencyLevel': result['urgencyLevel']?.toString() ?? 'low',
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  /// Stream latest diagnoses (most recent first) for the Suggested For You section
  static Stream<List<Map<String, dynamic>>> streamRecentDiagnoses({int limit = 5}) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return Stream.value([]);
    return _db
        .collection('users')
        .doc(user.uid)
        .collection('diagnoses')
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => {'id': d.id, ...d.data()})
            .toList());
  }
}
