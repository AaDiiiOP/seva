import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/services/auth_service.dart';
import '/services/firestore_service.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'otp_verify_model.dart';
export 'otp_verify_model.dart';

class OtpVerifyWidget extends StatefulWidget {
  const OtpVerifyWidget({
    super.key,
    this.email,
    this.password,
    this.fullName,
    this.phone,
  });

  final String? email;
  final String? password;
  final String? fullName;
  final String? phone;

  static String routeName = 'OtpVerify';
  static String routePath = '/otpVerify';

  @override
  State<OtpVerifyWidget> createState() => _OtpVerifyWidgetState();
}

class _OtpVerifyWidgetState extends State<OtpVerifyWidget> {
  late OtpVerifyModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final _otpController = TextEditingController();
  bool _verifying = false;
  bool _resending = false;
  int _secondsRemaining = 60;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OtpVerifyModel());
    _startTimer();
  }

  void _startTimer() {
    _secondsRemaining = 60;
    Future.doWhile(() async {
      await Future.delayed(Duration(seconds: 1));
      if (!mounted || _secondsRemaining <= 0) return false;
      setState(() => _secondsRemaining--);
      return true;
    });
  }

  @override
  void dispose() {
    _otpController.dispose();
    _model.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final code = _otpController.text.trim();
    if (code.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter the 6-digit code')),
      );
      return;
    }

    setState(() => _verifying = true);

    final ok = AuthService.verifyOtp(widget.email ?? '', code);
    if (!ok) {
      setState(() => _verifying = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Invalid or expired code. Please try again.'),
          backgroundColor: Color(0xFFE74C3C),
        ),
      );
      return;
    }

    // Verified! Now actually create the account
    try {
      await AuthService.signUp(
        email: widget.email ?? '',
        password: widget.password ?? '',
        fullName: widget.fullName ?? '',
        phone: widget.phone,
      );
      // Seed medicines
      FirestoreService.seedMedicinesIfEmpty().catchError((_) {});
      FFAppState().isLogin = true;
      FFAppState().currentPassword = widget.password ?? '';
      FFAppState().update(() {});

      if (!mounted) return;
      context.goNamed(HomeMainPageWidget.routeName);
    } catch (e) {
      if (!mounted) return;
      setState(() => _verifying = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AuthService.getReadableError(e) ?? 'Sign up failed'),
          backgroundColor: Color(0xFFE74C3C),
        ),
      );
    }
  }

  Future<void> _resend() async {
    if (_secondsRemaining > 0) return;
    setState(() => _resending = true);
    final sent = await AuthService.sendOtp(widget.email ?? '');
    if (!mounted) return;
    setState(() => _resending = false);
    if (sent) {
      _startTimer();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('New code sent to ${widget.email}')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not send code. Please check your internet.'),
          backgroundColor: Color(0xFFE74C3C),
        ),
      );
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
          title: Text('Verify Email',
              style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: FlutterFlowTheme.of(context).primaryText)),
          elevation: 0,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF2980B9).withOpacity(0.12),
                  ),
                  alignment: Alignment.center,
                  child: Icon(Icons.mark_email_read_outlined,
                      color: Color(0xFF2980B9), size: 40),
                ),
                SizedBox(height: 20),
                Text('Check your inbox',
                    style: GoogleFonts.inter(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: FlutterFlowTheme.of(context).primaryText)),
                SizedBox(height: 8),
                Text(
                    'We sent a 6-digit verification code to',
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        color: FlutterFlowTheme.of(context).secondaryText)),
                SizedBox(height: 4),
                Text(widget.email ?? '',
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2980B9))),
                SizedBox(height: 32),
                Text('Verification Code',
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: FlutterFlowTheme.of(context).primaryText)),
                SizedBox(height: 8),
                TextField(
                  controller: _otpController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 8,
                      color: FlutterFlowTheme.of(context).primaryText),
                  decoration: InputDecoration(
                    hintText: '------',
                    hintStyle: GoogleFonts.inter(
                        fontSize: 26,
                        letterSpacing: 8,
                        color: Colors.grey[400]),
                    counterText: '',
                    filled: true,
                    fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                    contentPadding: EdgeInsets.symmetric(vertical: 18),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).alternate),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).alternate),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Color(0xFF2980B9), width: 2),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                FFButtonWidget(
                  onPressed: _verifying ? null : _verify,
                  text: _verifying ? 'Verifying...' : 'Verify & Create Account',
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 52,
                    color: Color(0xFF2980B9),
                    textStyle: GoogleFonts.inter(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 15),
                    borderRadius: BorderRadius.circular(12),
                    elevation: 0,
                  ),
                ),
                SizedBox(height: 16),
                Center(
                  child: _secondsRemaining > 0
                      ? Text("Resend code in ${_secondsRemaining}s",
                          style: GoogleFonts.inter(
                              fontSize: 13,
                              color: Colors.grey[600]))
                      : TextButton(
                          onPressed: _resending ? null : _resend,
                          child: Text(
                              _resending ? 'Sending...' : 'Resend code',
                              style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF2980B9))),
                        ),
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Color(0xFFFEF9E7),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline,
                          color: Color(0xFFD68910), size: 16),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                            "Can't find the email? Check your spam folder. The code expires in 10 minutes.",
                            style: GoogleFonts.inter(
                                fontSize: 11, color: Color(0xFF7D6608))),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
