import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

/// Centralized service for calling Google's Gemini AI API
///
/// To use: replace YOUR_API_KEY_HERE with your actual Gemini API key
/// Get free key at: https://aistudio.google.com/app/apikey
class GeminiService {
  // TODO: Replace with your actual key if different
  static const String _apiKey = 'AIzaSyBp2X6cX4kcQDIlL0uDvYfdPW7Zul1zR_U';

  static const String _textModel = 'gemini-2.5-flash';
  static const String _visionModel = 'gemini-2.5-flash';

  static String get _textUrl =>
      'https://generativelanguage.googleapis.com/v1beta/models/$_textModel:generateContent?key=$_apiKey';

  static String get _visionUrl =>
      'https://generativelanguage.googleapis.com/v1beta/models/$_visionModel:generateContent?key=$_apiKey';

  /// Analyses a medical prescription or report image.
  /// Returns a map with diagnosis, medicines, labResults, summary.
  /// Uses a retry strategy: strict JSON first, then a simpler best-effort prompt.
  static Future<Map<String, dynamic>> analyzePrescriptionImage(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    final base64Image = base64Encode(bytes);

    // First attempt: detailed structured prompt
    try {
      final result = await _callVisionApi(
        base64Image: base64Image,
        prompt: _detailedPrescriptionPrompt(),
        temperature: 0.2,
        maxTokens: 6000,
      );
      if (_hasMeaningfulContent(result)) return result;
    } catch (_) {}

    // Second attempt: simpler prompt that works on tough handwriting
    try {
      final result = await _callVisionApi(
        base64Image: base64Image,
        prompt: _simplePrescriptionPrompt(),
        temperature: 0.4,
        maxTokens: 4000,
      );
      if (_hasMeaningfulContent(result)) return result;
      // Even if not "meaningful", return what we got — it's still better than failing
      return result;
    } catch (_) {}

    // Last resort: fully best-effort, no JSON requirement, just text
    try {
      final raw = await _callVisionApiText(
        base64Image: base64Image,
        prompt: '''Please describe what you see in this medical document image. List any medicine names, dosages, doctor names, or test results you can read. Be thorough even if handwriting is hard to read - mention anything legible.''',
      );
      if (raw.trim().isNotEmpty) {
        return {
          'documentType': 'other',
          'summary': raw.length > 500 ? raw.substring(0, 500) + '...' : raw,
          'doctorNotes': raw,
          'diagnosis': '',
          'medicines': [],
          'labResults': [],
          'urgencyNote': '',
          '_partial': true,
        };
      }
    } catch (_) {}

    // Total failure
    throw Exception('Could not extract any meaningful content from this image. Please try a clearer photo with good lighting.');
  }

  /// Check if the parsed result has any meaningful content
  static bool _hasMeaningfulContent(Map<String, dynamic> result) {
    final summary = (result['summary'] ?? '').toString().trim();
    final diagnosis = (result['diagnosis'] ?? '').toString().trim();
    final notes = (result['doctorNotes'] ?? '').toString().trim();
    final meds = (result['medicines'] as List?) ?? [];
    final labs = (result['labResults'] as List?) ?? [];
    return summary.length > 10 ||
        diagnosis.length > 3 ||
        notes.length > 10 ||
        meds.isNotEmpty ||
        labs.isNotEmpty;
  }

  static String _detailedPrescriptionPrompt() => '''You are an expert medical document analyser specializing in Indian medical documents (prescriptions in mixed English/Hindi/Bengali handwriting are common).

Analyse this medical image. It could be:
- A handwritten doctor's prescription (often messy handwriting - try your best to read)
- A blood test / lab report
- An ECG or other diagnostic report
- A clinic letterhead with notes

INSTRUCTIONS:
- Make your BEST EFFORT to read even messy handwriting. Indian doctor prescriptions are often hard to read.
- Identify medicine names from common Indian brands: Calpol, Crocin, Dolo, Pan-D, Pantop, Telma, Augmentin, Amoxil, Azithral, Combiflam, Librax, Flexon, etc.
- If you see "Tab." or "Cap." or "Syp." prefix, that's a tablet/capsule/syrup.
- Common dosage notations: "1-0-1" = morning and night; "1-1-1" = three times a day; "OD" = once daily; "BD" = twice daily; "TDS" = thrice daily; "SOS" = as needed; "x5d" = for 5 days
- Doctor's name is usually at the top with qualifications (MBBS, MD, etc.)
- The diagnosis is often abbreviated or written next to "C/O" (complaint of) or "Dx:"

Return ONLY a valid JSON object (no markdown wrapping, no text outside JSON):
{
  "documentType": "prescription | blood_report | ecg | other",
  "doctorName": "Dr. [Name] with qualifications if visible",
  "patientName": "Patient name if visible",
  "summary": "2-3 sentence plain English explanation a patient can understand",
  "diagnosis": "Condition being treated (decode abbreviations)",
  "doctorNotes": "Explanation of what the doctor wrote in simple language. Cover everything legible.",
  "medicines": [
    {
      "name": "Medicine name (best guess if handwriting is unclear)",
      "dosage": "e.g. 500mg or strength",
      "timing": "e.g. 1-0-1 means Morning and Night",
      "duration": "e.g. 5 days",
      "purpose": "Why this medicine was prescribed (infer from medicine type)"
    }
  ],
  "labResults": [
    {
      "testName": "Test name",
      "value": "Result value",
      "normalRange": "Normal reference range",
      "interpretation": "What this result means in simple terms"
    }
  ],
  "urgencyNote": "Any urgent advice for the patient if applicable"
}

CRITICAL: Even if you can only partially read the document, FILL IN whatever you can. Empty arrays are fine if there's no data of that type. Always provide a summary even if brief. Never return all-empty fields - extract SOMETHING useful.''';

  static String _simplePrescriptionPrompt() => '''Look at this medical document image. Even if the handwriting is hard to read, describe what you can see.

Return a JSON object:
{
  "documentType": "prescription",
  "summary": "Brief description of what this document is about",
  "doctorName": "Doctor name if visible",
  "doctorNotes": "Any text you can read from the document",
  "diagnosis": "Any condition mentioned",
  "medicines": [{"name": "...", "dosage": "...", "timing": "...", "duration": "...", "purpose": "..."}],
  "labResults": [],
  "urgencyNote": ""
}

Be liberal in your interpretation. Mention anything you can decipher.''';

  /// Internal: call Gemini Vision API and parse JSON response
  static Future<Map<String, dynamic>> _callVisionApi({
    required String base64Image,
    required String prompt,
    double temperature = 0.2,
    int maxTokens = 4096,
  }) async {
    final response = await http.post(
      Uri.parse(_visionUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {
                'inline_data': {
                  'mime_type': 'image/jpeg',
                  'data': base64Image,
                }
              },
              {'text': prompt},
            ]
          }
        ],
        'generationConfig': {
          'temperature': temperature,
          'maxOutputTokens': maxTokens,
          'responseMimeType': 'application/json',
        }
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Gemini API error: ${response.statusCode}');
    }
    final data = jsonDecode(response.body);
    final rawText =
        data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? '';
    return _safeParseJson(rawText);
  }

  /// Internal: call Gemini Vision API and return raw text (for fallback)
  static Future<String> _callVisionApiText({
    required String base64Image,
    required String prompt,
  }) async {
    final response = await http.post(
      Uri.parse(_visionUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {
                'inline_data': {
                  'mime_type': 'image/jpeg',
                  'data': base64Image,
                }
              },
              {'text': prompt},
            ]
          }
        ],
        'generationConfig': {
          'temperature': 0.5,
          'maxOutputTokens': 3000,
        }
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Gemini API error');
    }
    final data = jsonDecode(response.body);
    return data['candidates']?[0]?['content']?['parts']?[0]?['text']?.toString() ?? '';
  }

  /// Analyses symptoms and returns probabilistic diagnosis + remedies + specialist.
  static Future<Map<String, dynamic>> analyzeSymptoms({
    required String symptoms,
    String? age,
    String? gender,
  }) async {
    final prompt = '''You are a medical AI triage assistant. A patient has described their symptoms.
Patient: Age ${age ?? "unknown"}, Gender: ${gender ?? "unknown"}
Symptoms: $symptoms

Return ONLY a valid JSON object (no markdown, no explanation outside JSON) with this exact structure:
{
  "urgencyLevel": "low | medium | high | emergency",
  "urgencyMessage": "Short message about urgency",
  "probabilisticDiagnosis": [
    { "condition": "Condition name", "probability": 75, "explanation": "Brief reason" },
    { "condition": "Second possibility", "probability": 20, "explanation": "Brief reason" }
  ],
  "homeRemedies": ["Remedy 1", "Remedy 2", "Remedy 3"],
  "specialistNeeded": "General Physician / Dermatologist / Cardiologist / ENT / Orthopedic / Neurologist / Gastroenterologist / Pulmonologist / Psychiatrist / Gynecologist / Pediatrician / Ophthalmologist / Urologist / Endocrinologist",
  "doNotDo": ["Avoid 1", "Avoid 2"],
  "whenToSeekEmergency": "Describe symptoms that need immediate ER visit"
}''';

    try {
      final response = await http.post(
        Uri.parse(_textUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ],
          'generationConfig': {
            'temperature': 0.3,
            'maxOutputTokens': 1500,
          }
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final rawText =
            data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? '';
        final cleaned = rawText
            .replaceAll('```json', '')
            .replaceAll('```', '')
            .trim();
        return jsonDecode(cleaned);
      } else {
        throw Exception('Gemini API error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to analyse symptoms: $e');
    }
  }

  /// Finds best health insurance plans based on user profile.
  static Future<Map<String, dynamic>> findInsurance({
    required String age,
    required String gender,
    required String city,
    required String income,
    String? preExisting,
    String? familySize,
    String? budget,
  }) async {
    final prompt = '''You are a health insurance advisor in India. Based on the user's profile, recommend the best 4-5 health insurance plans from real Indian insurance companies (HDFC Ergo, Star Health, Care Health, Max Bupa / Niva Bupa, Aditya Birla, ICICI Lombard, Bajaj Allianz, Tata AIG, New India Assurance, Manipal Cigna, Reliance General, etc.).

User Profile:
- Age: $age
- Gender: $gender
- City: $city
- Annual Income: $income
- Pre-existing conditions: ${preExisting ?? "None"}
- Family size: ${familySize ?? "Individual"}
- Monthly budget: ${budget ?? "Flexible"}

Return ONLY a valid JSON object (no markdown, no text outside JSON) with this exact structure:
{
  "summary": "1-2 sentence overview of what plans suit this user best and why",
  "recommendations": [
    {
      "rank": 1,
      "insurerName": "e.g. HDFC Ergo",
      "planName": "e.g. Optima Secure",
      "coverageAmount": "e.g. 10 Lakhs",
      "monthlyPremium": "e.g. Rs. 1200",
      "annualPremium": "e.g. Rs. 14,400",
      "keyBenefits": ["Benefit 1", "Benefit 2", "Benefit 3"],
      "waitingPeriod": "e.g. 2 years for pre-existing",
      "networkHospitals": "e.g. 10,000+",
      "claimSettlementRatio": "e.g. 98%",
      "bestFor": "Why this plan fits this user",
      "cons": ["Con 1", "Con 2"]
    }
  ],
  "tips": ["Tip 1 about buying insurance", "Tip 2", "Tip 3"]
}

CRITICAL RULES:
1. Every recommendation MUST be from a DIFFERENT insurance company. Pick 5 distinct insurers from: HDFC Ergo, Star Health, Care Health, Niva Bupa, Aditya Birla Health, ICICI Lombard, Bajaj Allianz, Tata AIG, New India Assurance, Manipal Cigna, Reliance General, SBI General, Digit Insurance.

2. SCALE COVERAGE TO INCOME (suggest coverage range based on income, not premium directly):
   - Income < 5 LPA: Coverage 3-5 Lakhs
   - Income 5-10 LPA: Coverage 5-10 Lakhs
   - Income 10-20 LPA: Coverage 10-25 Lakhs
   - Income 20-40 LPA: Coverage 25-50 Lakhs (super top-up plans optional)
   - Income 40-75 LPA: Coverage 50 Lakhs to 1 Crore
   - Income 75 LPA+: Coverage 1-2 Crore with global coverage benefits

3. PREMIUM IS ANCHORED TO COVERAGE × AGE (this is critical - real Indian premiums for a healthy adult, individual cover):
   - 5 Lakh cover at age 25-30: ₹500-900/month, age 30-40: ₹700-1200, age 40-50: ₹1100-2000, age 50+: ₹1800-3500
   - 10 Lakh cover at age 25-30: ₹800-1400/month, age 30-40: ₹1200-2000, age 40-50: ₹1800-3200, age 50+: ₹3000-5500
   - 25 Lakh cover at age 25-30: ₹1500-2500/month, age 30-40: ₹2000-3500, age 40-50: ₹3000-5500, age 50+: ₹5000-9000
   - 50 Lakh cover at age 25-30: ₹2200-3500/month, age 30-40: ₹2800-4500, age 40-50: ₹4500-7500, age 50+: ₹7000-12000
   - 1 Crore cover at age 25-30: ₹3500-5500/month, age 30-40: ₹4500-7500, age 40-50: ₹7000-12000, age 50+: ₹12000-20000
   - 2 Crore cover at age 25-30: ₹6000-9000/month, age 30-40: ₹8000-13000, age 40-50: ₹13000-20000, age 50+: ₹20000-35000

   For families (2 adults + kids), multiply premium by 1.8x to 2.4x.
   For pre-existing conditions, add 25-50% loading on premium.

4. Vary premiums realistically across the 5 plans (different coverage amounts, different premium tiers — do NOT show similar prices for vastly different coverage).

5. Be city-specific - tier-1 cities (Mumbai, Delhi, Bangalore, Chennai, Hyderabad, Kolkata) have ~10-15% higher premiums than tier-2/3 cities.

6. Annual premium should be approximately monthly × 12, with a small discount (~5-8% off) for annual payment.

Keep each text field concise (max 15 words).''';

    try {
      final response = await http.post(
        Uri.parse(_textUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ],
          'generationConfig': {
            'temperature': 0.4,
            'maxOutputTokens': 8000,
            'responseMimeType': 'application/json',
          }
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final rawText =
            data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? '';
        return _safeParseJson(rawText);
      } else {
        throw Exception('Gemini API error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to find insurance: $e');
    }
  }

  /// Safely parse JSON from Gemini, handling truncation and common issues
  static Map<String, dynamic> _safeParseJson(String raw) {
    var cleaned = raw
        .replaceAll('```json', '')
        .replaceAll('```', '')
        .trim();

    // First try direct parse
    try {
      return jsonDecode(cleaned) as Map<String, dynamic>;
    } catch (_) {}

    // Try to find the largest valid JSON object by trimming from end
    // This handles cases where response was truncated
    int lastBrace = cleaned.lastIndexOf('}');
    while (lastBrace > 0) {
      final candidate = cleaned.substring(0, lastBrace + 1);
      try {
        return jsonDecode(candidate) as Map<String, dynamic>;
      } catch (_) {
        lastBrace = cleaned.lastIndexOf('}', lastBrace - 1);
      }
    }

    // Last resort: try to extract and fix unterminated strings
    // Find unmatched quotes and close them
    try {
      // Find the last complete "key": "value" pair and close everything after
      final match = RegExp(r'^(.*"[\w]+"\s*:\s*"[^"]*")', dotAll: true).firstMatch(cleaned);
      if (match != null) {
        String fixed = match.group(1) ?? '';
        // Close any open arrays and objects
        int openArrays = '['.allMatches(fixed).length - ']'.allMatches(fixed).length;
        int openObjects = '{'.allMatches(fixed).length - '}'.allMatches(fixed).length;
        for (int i = 0; i < openArrays; i++) fixed += ']';
        for (int i = 0; i < openObjects; i++) fixed += '}';
        return jsonDecode(fixed) as Map<String, dynamic>;
      }
    } catch (_) {}

    throw FormatException('Could not parse AI response');
  }

  /// Find nearby doctors for a given specialist type and city.
  /// Uses Gemini to generate realistic doctor data (names, timings, fees).
  static Future<List<Map<String, dynamic>>> findNearbyDoctors({
    required String specialistType,
    required String city,
  }) async {
    final prompt = '''You are a local medical directory assistant. A patient needs to see a "$specialistType" in $city, India.

Generate a realistic list of 4 qualified doctors of this specialty in or near $city with plausible clinic details.

Return ONLY a valid JSON array (no markdown, no text outside JSON) with this structure:
[
  {
    "name": "Dr. [realistic Indian name appropriate to that region]",
    "qualification": "e.g. MBBS, MD (Medicine)",
    "experience": "e.g. 12 years",
    "clinicName": "e.g. Sunshine Clinic",
    "area": "Specific area/locality in $city (use real localities)",
    "distanceKm": "e.g. 2.3",
    "timings": "e.g. Mon-Sat: 10 AM - 2 PM, 5 PM - 9 PM",
    "consultationFee": "e.g. 500",
    "rating": "e.g. 4.6",
    "availableToday": true,
    "nextSlot": "e.g. Today 6:30 PM"
  }
]

Use realistic Indian names (mix of male/female, varied surnames matching the region). Vary the timings, fees (300-1500 range based on city tier), experience (3-25 years), and distances (0.5-8 km). Use real-sounding locality names actually found in $city. Sort by distance (nearest first).''';

    try {
      final response = await http.post(
        Uri.parse(_textUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [{'parts': [{'text': prompt}]}],
          'generationConfig': {
            'temperature': 0.7,
            'maxOutputTokens': 2000,
            'responseMimeType': 'application/json',
          }
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final rawText =
            data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? '';
        final cleaned = rawText
            .replaceAll('```json', '')
            .replaceAll('```', '')
            .trim();
        final parsed = jsonDecode(cleaned);
        if (parsed is List) {
          return parsed.cast<Map<String, dynamic>>();
        }
        return [];
      }
    } catch (_) {}
    return [];
  }

  /// Get a daily health tip from Gemini
  static Future<String> getDailyHealthTip() async {
    final prompt = '''Give me ONE practical health tip for today in 1-2 short sentences (maximum 25 words). Make it actionable and specific. Return only the tip, no preamble, no quotes.''';
    try {
      final response = await http.post(
        Uri.parse(_textUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ],
          'generationConfig': {
            'temperature': 0.9,
            'maxOutputTokens': 100,
          }
        }),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return (data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? '')
            .toString()
            .trim();
      }
    } catch (_) {}
    return 'Drink 8 glasses of water today to stay hydrated and support overall health.';
  }
}
