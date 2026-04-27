import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'support_feedback_model.dart';
export 'support_feedback_model.dart';

class SupportFeedbackWidget extends StatefulWidget {
  const SupportFeedbackWidget({super.key});

  static String routeName = 'SupportFeedback';
  static String routePath = '/supportFeedback';

  @override
  State<SupportFeedbackWidget> createState() => _SupportFeedbackWidgetState();
}

class _SupportFeedbackWidgetState extends State<SupportFeedbackWidget> {
  late SupportFeedbackModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  static const String _supportEmail = 'aadiiiop341@gmail.com';
  static const String _supportPhone = '+918942840852';

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SupportFeedbackModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<void> _callPhone() async {
    final uri = Uri.parse('tel:$_supportPhone');
    try {
      await launchUrl(uri);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not open dialer')));
      }
    }
  }

  Future<void> _sendEmail() async {
    final uri = Uri.parse(
        'mailto:$_supportEmail?subject=${Uri.encodeComponent("Seva Support Request")}');
    try {
      await launchUrl(uri);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not open email app')));
      }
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
        title: Text('Support & Assistance',
            style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: FlutterFlowTheme.of(context).primaryText)),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("We're here to help anytime, 24/7",
                  style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: FlutterFlowTheme.of(context).primaryText)),
              SizedBox(height: 8),
              Text(
                  "Need assistance? Reach out to our support team. We're happy to help!",
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      color: FlutterFlowTheme.of(context).secondaryText)),
              SizedBox(height: 24),
              _contactTile(
                icon: Icons.phone_outlined,
                title: 'Call Support',
                value: _supportPhone,
                onTap: _callPhone,
              ),
              SizedBox(height: 12),
              _contactTile(
                icon: Icons.email_outlined,
                title: 'Email Support',
                value: _supportEmail,
                onTap: _sendEmail,
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Color(0xFFE8F8F5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline,
                        color: Color(0xFF16A085), size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                          'Average response time: 4 hours. For urgent medical concerns, please call your doctor or 112 (emergency).',
                          style: GoogleFonts.inter(
                              fontSize: 12, color: Color(0xFF0E6655))),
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

  Widget _contactTile({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: FlutterFlowTheme.of(context).alternate),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF2980B9).withOpacity(0.12),
              ),
              alignment: Alignment.center,
              child: Icon(icon, color: Color(0xFF2980B9), size: 20),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          color: FlutterFlowTheme.of(context).secondaryText)),
                  SizedBox(height: 2),
                  Text(value,
                      style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: FlutterFlowTheme.of(context).primaryText)),
                ],
              ),
            ),
            Icon(Icons.chevron_right,
                color: FlutterFlowTheme.of(context).secondaryText),
          ],
        ),
      ),
    );
  }
}
