import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/services/gemini_service.dart';
import '/services/diagnosis_history_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'ai_symptom_result_model.dart';
export 'ai_symptom_result_model.dart';

class AiSymptomResultWidget extends StatefulWidget {
  const AiSymptomResultWidget({
    super.key,
    this.symptoms,
    this.age,
    this.gender,
  });

  final String? symptoms;
  final String? age;
  final String? gender;

  static String routeName = 'AiSymptomResult';
  static String routePath = '/aiSymptomResult';

  @override
  State<AiSymptomResultWidget> createState() => _AiSymptomResultWidgetState();
}

class _AiSymptomResultWidgetState extends State<AiSymptomResultWidget> {
  late AiSymptomResultModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  bool _loading = true;
  Map<String, dynamic>? _result;
  String? _error;

  // Nearby doctors state (manual location selection)
  String? _selectedState;
  String? _selectedCity;
  List<Map<String, dynamic>> _doctors = [];
  bool _loadingDoctors = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AiSymptomResultModel());
    _fetch();
  }

  Future<void> _fetch() async {
    try {
      final result = await GeminiService.analyzeSymptoms(
        symptoms: widget.symptoms ?? 'Headache',
        age: widget.age,
        gender: widget.gender,
      );
      setState(() {
        _result = result;
        _loading = false;
      });
      // Save diagnosis to Firestore so it shows in home Suggested For You
      DiagnosisHistoryService.saveDiagnosis(
        symptoms: widget.symptoms ?? '',
        result: result,
      ).catchError((_) {});
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _findDoctors() async {
    if (_selectedCity == null || _selectedState == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please select your state and city first')));
      return;
    }
    setState(() => _loadingDoctors = true);
    try {
      final specialist = _result?['specialistNeeded']?.toString() ?? 'General Physician';
      final docs = await GeminiService.findNearbyDoctors(
        specialistType: specialist,
        city: '$_selectedCity, $_selectedState',
      );
      if (!mounted) return;
      setState(() {
        _doctors = docs;
        _loadingDoctors = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingDoctors = false);
    }
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Color _urgencyColor(String? level) {
    switch (level) {
      case 'emergency':
        return Color(0xFFE74C3C);
      case 'high':
        return Color(0xFFE67E22);
      case 'medium':
        return Color(0xFFF39C12);
      case 'low':
      default:
        return Color(0xFF27AE60);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      appBar: AppBar(
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        automaticallyImplyLeading: false,
        leading: InkWell(
          onTap: () => context.pop(),
          child: Icon(Icons.arrow_back_ios_new_rounded,
              color: FlutterFlowTheme.of(context).primaryText, size: 24),
        ),
        title: Text('AI Diagnosis',
            style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: FlutterFlowTheme.of(context).primaryText)),
        elevation: 0,
      ),
      body: SafeArea(
        child: _loading
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Color(0xFF2980B9)),
                    SizedBox(height: 16),
                    Text('AI analysing your symptoms...',
                        style: GoogleFonts.inter(
                            fontSize: 14,
                            color: FlutterFlowTheme.of(context).secondaryText)),
                  ],
                ),
              )
            : _error != null
                ? Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error_outline,
                              size: 48, color: Color(0xFFE74C3C)),
                          SizedBox(height: 12),
                          Text('Analysis failed',
                              style: GoogleFonts.inter(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text(_error!,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                  fontSize: 12, color: Colors.grey[700])),
                          SizedBox(height: 20),
                          FFButtonWidget(
                            onPressed: () {
                              setState(() {
                                _loading = true;
                                _error = null;
                              });
                              _fetch();
                            },
                            text: 'Retry',
                            options: FFButtonOptions(
                              width: 150,
                              height: 40,
                              color: Color(0xFF2980B9),
                              textStyle: GoogleFonts.inter(color: Colors.white),
                              borderRadius: BorderRadius.circular(8),
                              elevation: 0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Urgency banner
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: _urgencyColor(_result!['urgencyLevel']).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: _urgencyColor(_result!['urgencyLevel'])),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.flag_rounded,
                                  color: _urgencyColor(_result!['urgencyLevel']), size: 24),
                              SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Urgency: ${(_result!['urgencyLevel'] ?? 'unknown').toString().toUpperCase()}',
                                      style: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        color: _urgencyColor(_result!['urgencyLevel']),
                                        fontSize: 14,
                                      ),
                                    ),
                                    if (_result!['urgencyMessage'] != null)
                                      Text(_result!['urgencyMessage'],
                                          style: GoogleFonts.inter(fontSize: 12)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                        // Probabilistic diagnosis
                        if (_result!['probabilisticDiagnosis'] != null)
                          _section(
                            title: 'Possible Conditions',
                            icon: Icons.medical_information_outlined,
                            color: Color(0xFF2980B9),
                            child: Column(
                              children: (_result!['probabilisticDiagnosis'] as List)
                                  .map<Widget>((d) => _diagnosisRow(d))
                                  .toList(),
                            ),
                          ),
                        SizedBox(height: 12),
                        // Home remedies
                        if (_result!['homeRemedies'] != null &&
                            (_result!['homeRemedies'] as List).isNotEmpty)
                          _section(
                            title: 'Home Remedies',
                            icon: Icons.eco_outlined,
                            color: Color(0xFF27AE60),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: (_result!['homeRemedies'] as List)
                                  .map<Widget>((r) => _bulletRow(r.toString(), Color(0xFF27AE60)))
                                  .toList(),
                            ),
                          ),
                        SizedBox(height: 12),
                        // Don't do
                        if (_result!['doNotDo'] != null &&
                            (_result!['doNotDo'] as List).isNotEmpty)
                          _section(
                            title: 'Things to Avoid',
                            icon: Icons.do_not_disturb_on_outlined,
                            color: Color(0xFFE74C3C),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: (_result!['doNotDo'] as List)
                                  .map<Widget>((r) => _bulletRow(r.toString(), Color(0xFFE74C3C)))
                                  .toList(),
                            ),
                          ),
                        SizedBox(height: 12),
                        // Specialist
                        if (_result!['specialistNeeded'] != null)
                          _section(
                            title: 'Recommended Specialist',
                            icon: Icons.local_hospital_outlined,
                            color: Color(0xFF8E44AD),
                            child: Text(
                              _result!['specialistNeeded'].toString(),
                              style: GoogleFonts.inter(
                                  fontSize: 15, fontWeight: FontWeight.w500),
                            ),
                          ),
                        SizedBox(height: 12),
                        // Emergency
                        if (_result!['whenToSeekEmergency'] != null)
                          _section(
                            title: 'When to Visit ER',
                            icon: Icons.emergency_outlined,
                            color: Color(0xFFE74C3C),
                            child: Text(
                              _result!['whenToSeekEmergency'].toString(),
                              style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: Color(0xFFC0392B),
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        SizedBox(height: 12),
                        // Nearby doctors with manual location
                        _buildNearbyDoctors(),
                        SizedBox(height: 24),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).secondaryBackground,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: FlutterFlowTheme.of(context).alternate),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.info_outline, size: 16,
                                  color: FlutterFlowTheme.of(context).secondaryText),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'This AI analysis is informational only. Always consult a doctor for medical decisions.',
                                  style: GoogleFonts.inter(
                                      fontSize: 11,
                                      color: FlutterFlowTheme.of(context).secondaryText),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }

  Widget _section({
    required String title,
    required IconData icon,
    required Color color,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              SizedBox(width: 8),
              Text(title,
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.bold, fontSize: 14, color: color)),
            ],
          ),
          SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _diagnosisRow(dynamic d) {
    final prob = d['probability'] ?? 0;
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(d['condition']?.toString() ?? '',
                    style: GoogleFonts.inter(
                        fontSize: 14, fontWeight: FontWeight.w600)),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Color(0xFF2980B9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('$prob%',
                    style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          if (d['explanation'] != null)
            Padding(
              padding: EdgeInsets.only(top: 2),
              child: Text(d['explanation'].toString(),
                  style: GoogleFonts.inter(
                      fontSize: 12, color: Colors.grey[700])),
            ),
        ],
      ),
    );
  }

  Widget _bulletRow(String text, Color color) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.circle, size: 6, color: color),
          SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: GoogleFonts.inter(
                    fontSize: 13,
                    color: FlutterFlowTheme.of(context).primaryText)),
          ),
        ],
      ),
    );
  }

  // Indian states + their major cities for the dropdown
  static const Map<String, List<String>> _indianStateCities = {
    'Andhra Pradesh': ['Visakhapatnam', 'Vijayawada', 'Guntur', 'Nellore', 'Tirupati'],
    'Assam': ['Guwahati', 'Silchar', 'Dibrugarh', 'Jorhat'],
    'Bihar': ['Patna', 'Gaya', 'Bhagalpur', 'Muzaffarpur'],
    'Chhattisgarh': ['Raipur', 'Bhilai', 'Bilaspur'],
    'Delhi': ['New Delhi', 'North Delhi', 'South Delhi', 'East Delhi', 'West Delhi'],
    'Goa': ['Panaji', 'Margao', 'Vasco da Gama'],
    'Gujarat': ['Ahmedabad', 'Surat', 'Vadodara', 'Rajkot', 'Gandhinagar'],
    'Haryana': ['Gurugram', 'Faridabad', 'Panipat', 'Ambala', 'Karnal'],
    'Himachal Pradesh': ['Shimla', 'Manali', 'Dharamshala'],
    'Jharkhand': ['Ranchi', 'Jamshedpur', 'Dhanbad'],
    'Karnataka': ['Bangalore', 'Mysore', 'Mangalore', 'Hubli', 'Belgaum'],
    'Kerala': ['Thiruvananthapuram', 'Kochi', 'Kozhikode', 'Thrissur'],
    'Madhya Pradesh': ['Bhopal', 'Indore', 'Gwalior', 'Jabalpur', 'Ujjain'],
    'Maharashtra': ['Mumbai', 'Pune', 'Nagpur', 'Nashik', 'Aurangabad', 'Thane'],
    'Odisha': ['Bhubaneswar', 'Cuttack', 'Rourkela'],
    'Punjab': ['Ludhiana', 'Amritsar', 'Jalandhar', 'Chandigarh', 'Patiala'],
    'Rajasthan': ['Jaipur', 'Jodhpur', 'Udaipur', 'Kota', 'Ajmer'],
    'Tamil Nadu': ['Chennai', 'Coimbatore', 'Madurai', 'Salem', 'Tiruchirappalli'],
    'Telangana': ['Hyderabad', 'Warangal', 'Nizamabad'],
    'Uttar Pradesh': ['Lucknow', 'Kanpur', 'Meerut', 'Agra', 'Varanasi', 'Noida', 'Ghaziabad'],
    'Uttarakhand': ['Dehradun', 'Haridwar', 'Roorkee', 'Nainital'],
    'West Bengal': ['Kolkata', 'Howrah', 'Durgapur', 'Asansol', 'Siliguri'],
  };

  Widget _buildNearbyDoctors() {
    final specialist = _result?['specialistNeeded']?.toString() ?? 'Doctor';
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF2980B9).withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFF2980B9).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on_outlined, color: Color(0xFF2980B9), size: 20),
              SizedBox(width: 8),
              Expanded(
                child: Text('Find a $specialist near you',
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xFF2980B9))),
              ),
            ],
          ),
          SizedBox(height: 12),
          // State + City dropdowns side by side
          Row(
            children: [
              Expanded(
                child: _stateDropdown(),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _cityDropdown(),
              ),
            ],
          ),
          SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _loadingDoctors ? null : _findDoctors,
              icon: _loadingDoctors
                  ? SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                  : Icon(Icons.search, size: 16, color: Colors.white),
              label: Text(_loadingDoctors ? 'Searching...' : 'Find Doctors'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF2980B9),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: EdgeInsets.symmetric(vertical: 12),
                textStyle: GoogleFonts.inter(
                    fontSize: 13, fontWeight: FontWeight.w600),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
          if (_doctors.isNotEmpty) ...[
            SizedBox(height: 14),
            ..._doctors.map<Widget>((d) => _doctorCard(d)).toList(),
          ],
        ],
      ),
    );
  }

  Widget _stateDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedState,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: 'State',
        labelStyle: GoogleFonts.inter(fontSize: 12),
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        filled: true,
        fillColor: FlutterFlowTheme.of(context).secondaryBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
      ),
      style: GoogleFonts.inter(
          fontSize: 13, color: FlutterFlowTheme.of(context).primaryText),
      items: _indianStateCities.keys.map((s) {
        return DropdownMenuItem(value: s, child: Text(s));
      }).toList(),
      onChanged: (v) {
        setState(() {
          _selectedState = v;
          _selectedCity = null; // reset city when state changes
        });
      },
    );
  }

  Widget _cityDropdown() {
    final cities = _selectedState == null
        ? <String>[]
        : (_indianStateCities[_selectedState] ?? []);
    return DropdownButtonFormField<String>(
      value: _selectedCity,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: 'City',
        labelStyle: GoogleFonts.inter(fontSize: 12),
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        filled: true,
        fillColor: FlutterFlowTheme.of(context).secondaryBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
      ),
      style: GoogleFonts.inter(
          fontSize: 13, color: FlutterFlowTheme.of(context).primaryText),
      items: cities.map((c) {
        return DropdownMenuItem(value: c, child: Text(c));
      }).toList(),
      onChanged: cities.isEmpty
          ? null
          : (v) => setState(() => _selectedCity = v),
    );
  }

  Widget _doctorCard(Map<String, dynamic> d) {
    final available = d['availableToday'] == true;
    final rating = d['rating']?.toString() ?? '';
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: FlutterFlowTheme.of(context).alternate),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF2980B9).withOpacity(0.15),
                ),
                alignment: Alignment.center,
                child: Icon(Icons.person_rounded,
                    color: Color(0xFF2980B9), size: 22),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(d['name']?.toString() ?? '',
                        style: GoogleFonts.inter(
                            fontSize: 14, fontWeight: FontWeight.w600)),
                    SizedBox(height: 2),
                    Text(
                        '${d['qualification'] ?? ''} • ${d['experience'] ?? ''}',
                        style: GoogleFonts.inter(
                            fontSize: 11, color: Colors.grey[700])),
                  ],
                ),
              ),
              if (rating.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: Color(0xFF27AE60),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star, color: Colors.white, size: 11),
                      SizedBox(width: 2),
                      Text(rating,
                          style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
            ],
          ),
          SizedBox(height: 10),
          _doctorInfoRow(Icons.medical_services_outlined,
              '${d['clinicName'] ?? ''} • ${d['area'] ?? ''}'),
          _doctorInfoRow(Icons.directions_walk,
              '${d['distanceKm'] ?? '-'} km away'),
          _doctorInfoRow(Icons.access_time, d['timings']?.toString() ?? ''),
          SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFFE67E22).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text('₹${d['consultationFee'] ?? '-'} consult',
                    style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFE67E22))),
              ),
              SizedBox(width: 6),
              if (available)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Color(0xFF27AE60).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle,
                          size: 11, color: Color(0xFF27AE60)),
                      SizedBox(width: 3),
                      Text(d['nextSlot']?.toString() ?? 'Available',
                          style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF27AE60))),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _doctorInfoRow(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 13, color: Colors.grey[600]),
          SizedBox(width: 6),
          Expanded(
            child: Text(text,
                style: GoogleFonts.inter(
                    fontSize: 11, color: Colors.grey[700])),
          ),
        ],
      ),
    );
  }
}
