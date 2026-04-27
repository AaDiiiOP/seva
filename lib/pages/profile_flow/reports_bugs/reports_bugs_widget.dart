import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'reports_bugs_model.dart';
export 'reports_bugs_model.dart';

class ReportsBugsWidget extends StatefulWidget {
  const ReportsBugsWidget({super.key});

  static String routeName = 'ReportsBugs';
  static String routePath = '/reportsBugs';

  @override
  State<ReportsBugsWidget> createState() => _ReportsBugsWidgetState();
}

class _ReportsBugsWidgetState extends State<ReportsBugsWidget> {
  late ReportsBugsModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  static const String _supportEmail = 'aadiiiop341@gmail.com';

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReportsBugsModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<void> _emailReport(String category) async {
    final subject = Uri.encodeComponent('Seva App - $category');
    final body = Uri.encodeComponent(
        'Category: $category\n\nPlease describe the issue in detail:\n\n\n'
        '---\nDevice info: (auto)\nApp version: 1.0\n');
    final uri = Uri.parse('mailto:$_supportEmail?subject=$subject&body=$body');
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
        title: Text('Reports & Bugs',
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
              Text('Report an issue',
                  style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: FlutterFlowTheme.of(context).primaryText)),
              SizedBox(height: 8),
              Text(
                  'Pick a category — tapping it will draft an email to our support team.',
                  style: GoogleFonts.inter(
                      fontSize: 13,
                      color: FlutterFlowTheme.of(context).secondaryText)),
              SizedBox(height: 24),
              _category(
                  'AI Triage / Symptom Checker',
                  'AI gave wrong/odd suggestions or failed to load',
                  Icons.psychology_outlined),
              _category(
                  'Rx Reader',
                  'Could not extract data from prescription or report',
                  Icons.document_scanner_outlined),
              _category(
                  'Order / Payment Issues',
                  'Issues placing or tracking medicine orders',
                  Icons.shopping_bag_outlined),
              _category(
                  'SafePulse',
                  'Check-in not working, alerts not sent',
                  Icons.favorite_outline),
              _category(
                  'App Crashes & Freezes',
                  'App becomes unresponsive or shuts down',
                  Icons.error_outline),
              _category(
                  'Other Issues',
                  'Anything not covered above',
                  Icons.more_horiz_rounded),
            ],
          ),
        ),
      ),
    );
  }

  Widget _category(String title, String subtitle, IconData icon) {
    return InkWell(
      onTap: () => _emailReport(title),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: FlutterFlowTheme.of(context).alternate),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFE74C3C).withOpacity(0.12),
              ),
              alignment: Alignment.center,
              child: Icon(icon, color: Color(0xFFE74C3C), size: 18),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: FlutterFlowTheme.of(context).primaryText)),
                  SizedBox(height: 2),
                  Text(subtitle,
                      style: GoogleFonts.inter(
                          fontSize: 11,
                          color: FlutterFlowTheme.of(context).secondaryText)),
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
