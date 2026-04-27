import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'terms_conditions_model.dart';
export 'terms_conditions_model.dart';

class TermsConditionsWidget extends StatefulWidget {
  const TermsConditionsWidget({super.key});

  static String routeName = 'TermsConditions';
  static String routePath = '/termsConditions';

  @override
  State<TermsConditionsWidget> createState() => _TermsConditionsWidgetState();
}

class _TermsConditionsWidgetState extends State<TermsConditionsWidget> {
  late TermsConditionsModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TermsConditionsModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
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
        title: Text('Terms & Conditions',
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
              Text('Last updated: April 2026',
                  style: GoogleFonts.inter(
                      fontSize: 12, color: Colors.grey[600])),
              SizedBox(height: 20),
              _section('1. Acceptance of Terms',
                  'By creating an account or using the Seva mobile application ("Seva", "we", "us"), you agree to be bound by these Terms & Conditions. If you do not agree, please do not use the app.'),
              _section('2. Health Information Disclaimer',
                  'Seva provides AI-powered health information including symptom analysis, prescription reading, doctor recommendations, and insurance suggestions. THIS IS NOT MEDICAL ADVICE. AI-generated content is for informational purposes only. Always consult a qualified medical professional before making health decisions, starting or stopping any treatment, or in case of an emergency.'),
              _section('3. AI Accuracy & Limitations',
                  'Seva uses Google Gemini AI for analysis. While we strive for accuracy, AI can produce errors, hallucinations, or incomplete results. Prescription Reader output should always be cross-verified with the original document and your prescribing doctor. Symptom analysis is probabilistic, not diagnostic.'),
              _section('4. SafePulse Emergency Alerts',
                  'SafePulse is a self-managed safety check-in feature. If you do not check in for 48 hours, your designated emergency contact will be notified via email and SMS. Seva is not a medical alert service and cannot guarantee that alerts will be delivered or acted upon. Do not rely on SafePulse as your primary emergency response system.'),
              _section('5. Medicine Orders',
                  'Medicine ordering through Seva is a demonstration feature. Orders are recorded but actual fulfillment, delivery, and prescription verification are not part of the current MVP. Always purchase medicines from licensed pharmacies with valid prescriptions.'),
              _section('6. User Account & Data',
                  'You are responsible for safeguarding your password. Your data is stored securely on Google Firebase. Personal information is used solely to provide app features and is never sold to third parties. You may request account deletion by contacting support.'),
              _section('7. Acceptable Use',
                  'You agree not to misuse the app, attempt to extract data via automation, share your account, or use the app for any unlawful purpose. We may suspend or terminate accounts that violate these terms.'),
              _section('8. Intellectual Property',
                  'The Seva name, logo, and app design are owned by the developer. You may not reproduce or modify them without permission. Third-party assets (Google, Firebase, Gemini, fonts) belong to their respective owners.'),
              _section('9. Limitation of Liability',
                  'Seva is provided "as-is" without warranties. The developer is not liable for any health outcomes, financial loss, or damages resulting from use of the app or AI-generated content. You use Seva at your own risk.'),
              _section('10. Changes to Terms',
                  'We may update these terms periodically. Continued use of the app after updates constitutes acceptance of the revised terms.'),
              _section('11. Contact',
                  'For questions or concerns, contact us at aadiiiop341@gmail.com or +91 8942840852.'),
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Color(0xFFFEF9E7),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Color(0xFFD68910).withOpacity(0.3)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.warning_amber_rounded,
                        color: Color(0xFFD68910), size: 18),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                          'In a medical emergency, call 112 (India) or your local emergency number immediately. Do not rely on this app for urgent medical situations.',
                          style: GoogleFonts.inter(
                              fontSize: 12,
                              color: Color(0xFF7D6608),
                              fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _section(String title, String body) {
    return Padding(
      padding: EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: FlutterFlowTheme.of(context).primaryText)),
          SizedBox(height: 6),
          Text(body,
              style: GoogleFonts.inter(
                  fontSize: 13,
                  height: 1.5,
                  color: FlutterFlowTheme.of(context).secondaryText)),
        ],
      ),
    );
  }
}
