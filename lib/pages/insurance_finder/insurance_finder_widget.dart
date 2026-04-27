import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/services/gemini_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'insurance_finder_model.dart';
export 'insurance_finder_model.dart';

class InsuranceFinderWidget extends StatefulWidget {
  const InsuranceFinderWidget({super.key});

  static String routeName = 'InsuranceFinder';
  static String routePath = '/insuranceFinder';

  @override
  State<InsuranceFinderWidget> createState() => _InsuranceFinderWidgetState();
}

class _InsuranceFinderWidgetState extends State<InsuranceFinderWidget> {
  late InsuranceFinderModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();

  final _ageCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _incomeCtrl = TextEditingController();
  final _preExistingCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();

  String _gender = 'Male';
  String _familySize = 'Individual';

  bool _loading = false;
  Map<String, dynamic>? _result;
  String? _error;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InsuranceFinderModel());
  }

  @override
  void dispose() {
    _model.dispose();
    _ageCtrl.dispose();
    _cityCtrl.dispose();
    _incomeCtrl.dispose();
    _preExistingCtrl.dispose();
    _budgetCtrl.dispose();
    super.dispose();
  }

  Future<void> _findInsurance() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
      _result = null;
    });
    try {
      final result = await GeminiService.findInsurance(
        age: _ageCtrl.text.trim(),
        gender: _gender,
        city: _cityCtrl.text.trim(),
        income: _incomeCtrl.text.trim(),
        preExisting: _preExistingCtrl.text.trim().isEmpty
            ? 'None'
            : _preExistingCtrl.text.trim(),
        familySize: _familySize,
        budget: _budgetCtrl.text.trim().isEmpty ? 'Flexible' : _budgetCtrl.text.trim(),
      );
      setState(() {
        _result = result;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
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
          title: Text('Get Insured',
              style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: FlutterFlowTheme.of(context).primaryText)),
          elevation: 0,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: _result != null ? _buildResults() : _buildForm(),
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFE8F8F5), Color(0xFFD1F2EB)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.shield_outlined, color: Color(0xFF16A085), size: 32),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AI-Powered Insurance Finder',
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Color(0xFF0E6655))),
                      SizedBox(height: 4),
                      Text(
                          'Answer a few questions to get personalized health insurance recommendations',
                          style: GoogleFonts.inter(
                              fontSize: 12, color: Color(0xFF148F77))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          _sectionLabel('Basic Information'),
          _textField(
              controller: _ageCtrl,
              label: 'Age',
              hint: 'e.g. 28',
              icon: Icons.cake_outlined,
              keyboardType: TextInputType.number),
          SizedBox(height: 12),
          _dropdown(
              label: 'Gender',
              icon: Icons.person_outline,
              value: _gender,
              items: ['Male', 'Female', 'Other'],
              onChanged: (v) => setState(() => _gender = v!)),
          SizedBox(height: 12),
          _textField(
              controller: _cityCtrl,
              label: 'City',
              hint: 'e.g. Meerut',
              icon: Icons.location_city_outlined),
          SizedBox(height: 20),
          _sectionLabel('Financial Details'),
          _textField(
              controller: _incomeCtrl,
              label: 'Annual Income',
              hint: 'e.g. Rs 6 LPA',
              icon: Icons.currency_rupee),
          SizedBox(height: 12),
          _textField(
              controller: _budgetCtrl,
              label: 'Monthly Budget (optional)',
              hint: 'e.g. Rs 1500',
              icon: Icons.account_balance_wallet_outlined,
              required: false),
          SizedBox(height: 20),
          _sectionLabel('Coverage Details'),
          _dropdown(
              label: 'Coverage for',
              icon: Icons.people_outline,
              value: _familySize,
              items: ['Individual', 'Self + Spouse', 'Family of 3', 'Family of 4', 'Family of 5+'],
              onChanged: (v) => setState(() => _familySize = v!)),
          SizedBox(height: 12),
          _textField(
              controller: _preExistingCtrl,
              label: 'Pre-existing conditions (optional)',
              hint: 'e.g. Diabetes, BP, or leave blank',
              icon: Icons.medical_information_outlined,
              required: false,
              maxLines: 2),
          SizedBox(height: 28),
          if (_error != null)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Color(0xFFFDEDEC),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Color(0xFFE74C3C)),
              ),
              child: Text(_error!,
                  style: GoogleFonts.inter(
                      color: Color(0xFFC0392B), fontSize: 12)),
            ),
          FFButtonWidget(
            onPressed: _loading ? null : _findInsurance,
            text: _loading ? 'Finding best plans...' : 'Find My Best Insurance',
            icon: _loading
                ? SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white))
                : Icon(Icons.shield_outlined, size: 18, color: Colors.white),
            options: FFButtonOptions(
              width: double.infinity,
              height: 52,
              color: Color(0xFF16A085),
              textStyle: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16),
              borderRadius: BorderRadius.circular(12),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Summary
        if (_result!['summary'] != null)
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFE8F8F5), Color(0xFFD1F2EB)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.verified_outlined, color: Color(0xFF16A085), size: 24),
                SizedBox(width: 10),
                Expanded(
                  child: Text(_result!['summary'].toString(),
                      style: GoogleFonts.inter(
                          fontSize: 13,
                          color: Color(0xFF0E6655),
                          fontWeight: FontWeight.w500)),
                ),
              ],
            ),
          ),
        SizedBox(height: 20),
        Text('Recommended Plans',
            style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: FlutterFlowTheme.of(context).primaryText)),
        SizedBox(height: 12),
        ...((_result!['recommendations'] as List?) ?? []).map<Widget>((rec) => _planCard(rec)).toList(),
        if (_result!['tips'] != null &&
            (_result!['tips'] as List).isNotEmpty) ...[
          SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFFFEF9E7),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Color(0xFFF4D03F)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.lightbulb_outline, color: Color(0xFFB7950B), size: 20),
                    SizedBox(width: 8),
                    Text('Tips for Buying Insurance',
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Color(0xFFB7950B))),
                  ],
                ),
                SizedBox(height: 10),
                ...((_result!['tips'] as List).map<Widget>((t) => Padding(
                      padding: EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('• ', style: GoogleFonts.inter(color: Color(0xFFB7950B))),
                          Expanded(
                            child: Text(t.toString(),
                                style: GoogleFonts.inter(
                                    fontSize: 13, color: Color(0xFF7D6608))),
                          ),
                        ],
                      ),
                    ))),
              ],
            ),
          ),
        ],
        SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: () => setState(() => _result = null),
          icon: Icon(Icons.refresh_rounded, size: 16),
          label: Text('Search Again'),
          style: OutlinedButton.styleFrom(
            minimumSize: Size(double.infinity, 44),
            foregroundColor: Color(0xFF16A085),
            side: BorderSide(color: Color(0xFF16A085)),
          ),
        ),
        SizedBox(height: 16),
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: FlutterFlowTheme.of(context).alternate),
          ),
          child: Text(
            'Note: These are AI-generated recommendations. Please verify details directly with the insurer before purchasing.',
            style: GoogleFonts.inter(
                fontSize: 11,
                color: FlutterFlowTheme.of(context).secondaryText),
          ),
        ),
      ],
    );
  }

  Widget _planCard(dynamic rec) {
    final rank = rec['rank']?.toString() ?? '';
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: rank == '1'
                ? Color(0xFF16A085)
                : FlutterFlowTheme.of(context).alternate,
            width: rank == '1' ? 2 : 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: rank == '1'
                  ? Color(0xFF16A085)
                  : Color(0xFF2980B9),
              borderRadius: BorderRadius.vertical(top: Radius.circular(13)),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.22),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('#$rank',
                      style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold)),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(rec['insurerName']?.toString() ?? '',
                          style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold)),
                      Text(rec['planName']?.toString() ?? '',
                          style: GoogleFonts.inter(
                              color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ),
                if (rank == '1')
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Color(0xFFF1C40F),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('BEST',
                        style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF7D6608))),
                  ),
              ],
            ),
          ),
          // Pricing row
          Container(
            color: FlutterFlowTheme.of(context).primaryBackground,
            padding: EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _pricePill('Coverage', rec['coverageAmount']?.toString() ?? '-', Color(0xFF2980B9)),
                _pricePill('Per Month', rec['monthlyPremium']?.toString() ?? '-', Color(0xFFE67E22)),
                _pricePill('Per Year', rec['annualPremium']?.toString() ?? '-', Color(0xFF16A085)),
              ],
            ),
          ),
          // Body
          Padding(
            padding: EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (rec['bestFor'] != null)
                  Container(
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Color(0xFFE8F8F5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.thumb_up_outlined,
                            color: Color(0xFF16A085), size: 14),
                        SizedBox(width: 6),
                        Expanded(
                          child: Text(rec['bestFor'].toString(),
                              style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Color(0xFF0E6655),
                                  fontWeight: FontWeight.w500)),
                        ),
                      ],
                    ),
                  ),
                if (rec['keyBenefits'] != null &&
                    (rec['keyBenefits'] as List).isNotEmpty) ...[
                  Text('Key Benefits',
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: FlutterFlowTheme.of(context).primaryText)),
                  SizedBox(height: 6),
                  ...((rec['keyBenefits'] as List).map<Widget>((b) => Padding(
                        padding: EdgeInsets.only(bottom: 3),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.check_circle_outline,
                                color: Color(0xFF16A085), size: 14),
                            SizedBox(width: 6),
                            Expanded(
                              child: Text(b.toString(),
                                  style: GoogleFonts.inter(fontSize: 12)),
                            ),
                          ],
                        ),
                      ))),
                ],
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _infoPill(Icons.access_time_outlined,
                          rec['waitingPeriod']?.toString() ?? '-'),
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: _infoPill(Icons.local_hospital_outlined,
                          rec['networkHospitals']?.toString() ?? '-'),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                _infoPill(Icons.verified_user_outlined,
                    'Claim Ratio: ${rec['claimSettlementRatio']?.toString() ?? '-'}'),
                if (rec['cons'] != null &&
                    (rec['cons'] as List).isNotEmpty) ...[
                  SizedBox(height: 10),
                  Text('Things to Note',
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Color(0xFFE67E22))),
                  SizedBox(height: 4),
                  ...((rec['cons'] as List).map<Widget>((c) => Padding(
                        padding: EdgeInsets.only(bottom: 2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.info_outline,
                                color: Color(0xFFE67E22), size: 12),
                            SizedBox(width: 6),
                            Expanded(
                              child: Text(c.toString(),
                                  style: GoogleFonts.inter(
                                      fontSize: 11,
                                      color: Color(0xFF784212))),
                            ),
                          ],
                        ),
                      ))),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pricePill(String label, String value, Color color) {
    return Column(
      children: [
        Text(label,
            style: GoogleFonts.inter(
                fontSize: 10,
                color: FlutterFlowTheme.of(context).secondaryText)),
        SizedBox(height: 3),
        Text(value,
            style: GoogleFonts.inter(
                fontSize: 13, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _infoPill(IconData icon, String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: FlutterFlowTheme.of(context).alternate),
      ),
      child: Row(
        children: [
          Icon(icon, size: 13,
              color: FlutterFlowTheme.of(context).secondaryText),
          SizedBox(width: 4),
          Expanded(
            child: Text(text,
                style: GoogleFonts.inter(
                    fontSize: 10,
                    color: FlutterFlowTheme.of(context).primaryText),
                overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Text(text,
          style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: FlutterFlowTheme.of(context).secondaryText)),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    bool required = true,
    int? maxLines,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines ?? 1,
      validator: required
          ? (v) => (v == null || v.trim().isEmpty) ? '$label required' : null
          : null,
      style: GoogleFonts.inter(fontSize: 14,
          color: FlutterFlowTheme.of(context).primaryText),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, size: 20,
            color: FlutterFlowTheme.of(context).secondaryText),
        labelStyle: GoogleFonts.inter(fontSize: 13,
            color: FlutterFlowTheme.of(context).secondaryText),
        hintStyle: GoogleFonts.inter(fontSize: 13,
            color: FlutterFlowTheme.of(context).secondaryText),
        filled: true,
        fillColor: FlutterFlowTheme.of(context).secondaryBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color(0xFF16A085), width: 2),
        ),
      ),
    );
  }

  Widget _dropdown({
    required String label,
    required IconData icon,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e,
              style: GoogleFonts.inter(fontSize: 14,
                  color: FlutterFlowTheme.of(context).primaryText))))
          .toList(),
      onChanged: onChanged,
      style: GoogleFonts.inter(fontSize: 14,
          color: FlutterFlowTheme.of(context).primaryText),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20,
            color: FlutterFlowTheme.of(context).secondaryText),
        labelStyle: GoogleFonts.inter(fontSize: 13,
            color: FlutterFlowTheme.of(context).secondaryText),
        filled: true,
        fillColor: FlutterFlowTheme.of(context).secondaryBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: FlutterFlowTheme.of(context).alternate),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color(0xFF16A085), width: 2),
        ),
      ),
    );
  }
}
