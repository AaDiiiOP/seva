import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/services/safe_pulse_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'safe_pulse_setup_model.dart';
export 'safe_pulse_setup_model.dart';

class SafePulseSetupWidget extends StatefulWidget {
  const SafePulseSetupWidget({super.key});

  static String routeName = 'SafePulseSetup';
  static String routePath = '/safePulseSetup';

  @override
  State<SafePulseSetupWidget> createState() => _SafePulseSetupWidgetState();
}

class _SafePulseSetupWidgetState extends State<SafePulseSetupWidget> {
  late SafePulseSetupModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final _userNameCtrl = TextEditingController();
  final _contactNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SafePulseSetupModel());
    _loadExisting();
  }

  Future<void> _loadExisting() async {
    final contact = await SafePulseService.getContact();
    _userNameCtrl.text = contact['userName'] ?? '';
    _contactNameCtrl.text = contact['contactName'] ?? '';
    _emailCtrl.text = contact['email'] ?? '';
    _phoneCtrl.text = contact['phone'] ?? '';
    setState(() {});
  }

  @override
  void dispose() {
    _model.dispose();
    _userNameCtrl.dispose();
    _contactNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await SafePulseService.saveEmergencyContact(
      userName: _userNameCtrl.text.trim(),
      contactName: _contactNameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
    );
    setState(() => _saving = false);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ Emergency contact saved!'),
        backgroundColor: Color(0xFF2ECC71),
      ),
    );
    await Future.delayed(Duration(milliseconds: 600));
    if (mounted) context.pushReplacementNamed('SafePulse');
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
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
          title: Text('SafePulse Setup',
              style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: FlutterFlowTheme.of(context).primaryText)),
          elevation: 0,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFD5F5E3), Color(0xFFABEBC6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.favorite_rounded, color: Color(0xFF1E8449)),
                            SizedBox(width: 8),
                            Text('How SafePulse works',
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: Color(0xFF1E8449))),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          '• Tap the "I\'m Okay" button once every 24 hours\n'
                          '• If you miss check-in for 48 hours, your emergency contact is alerted via email and SMS\n'
                          '• Designed for people who live alone',
                          style: GoogleFonts.inter(
                              fontSize: 13, color: Color(0xFF1E8449), height: 1.5),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Text('Your Details',
                      style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: FlutterFlowTheme.of(context).primaryText)),
                  SizedBox(height: 12),
                  _textField(
                      controller: _userNameCtrl,
                      label: 'Your Name',
                      hint: 'e.g. Samir',
                      icon: Icons.person_outline),
                  SizedBox(height: 24),
                  Text('Emergency Contact',
                      style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: FlutterFlowTheme.of(context).primaryText)),
                  SizedBox(height: 4),
                  Text(
                    'Person who should be alerted if you miss a check-in',
                    style: GoogleFonts.inter(
                        fontSize: 12,
                        color: FlutterFlowTheme.of(context).secondaryText),
                  ),
                  SizedBox(height: 12),
                  _textField(
                      controller: _contactNameCtrl,
                      label: 'Contact Name',
                      hint: 'e.g. Mom / Dad / Friend',
                      icon: Icons.contact_emergency_outlined),
                  SizedBox(height: 12),
                  _textField(
                      controller: _emailCtrl,
                      label: 'Email',
                      hint: 'example@email.com',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Email required';
                        if (!v.contains('@')) return 'Invalid email';
                        return null;
                      }),
                  SizedBox(height: 12),
                  _textField(
                      controller: _phoneCtrl,
                      label: 'Phone Number',
                      hint: '+91XXXXXXXXXX',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Phone required';
                        if (v.length < 10) return 'Invalid phone';
                        return null;
                      }),
                  SizedBox(height: 32),
                  FFButtonWidget(
                    onPressed: _saving ? null : _save,
                    text: _saving ? 'Saving...' : 'Enable SafePulse',
                    icon: _saving
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white))
                        : Icon(Icons.shield_outlined, color: Colors.white, size: 18),
                    options: FFButtonOptions(
                      width: double.infinity,
                      height: 52,
                      color: Color(0xFF2ECC71),
                      textStyle: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                      borderRadius: BorderRadius.circular(12),
                      elevation: 0,
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator ?? (v) => (v == null || v.isEmpty) ? '$label required' : null,
      style: GoogleFonts.inter(fontSize: 14, color: FlutterFlowTheme.of(context).primaryText),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, size: 20, color: FlutterFlowTheme.of(context).secondaryText),
        labelStyle: GoogleFonts.inter(
            fontSize: 14, color: FlutterFlowTheme.of(context).secondaryText),
        hintStyle: GoogleFonts.inter(
            fontSize: 14, color: FlutterFlowTheme.of(context).secondaryText),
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
          borderSide: BorderSide(color: Color(0xFF2ECC71), width: 2),
        ),
      ),
    );
  }
}
