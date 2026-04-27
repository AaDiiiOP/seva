import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/services/safe_pulse_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'safe_pulse_model.dart';
export 'safe_pulse_model.dart';

class SafePulseWidget extends StatefulWidget {
  const SafePulseWidget({super.key});

  static String routeName = 'SafePulse';
  static String routePath = '/safePulse';

  @override
  State<SafePulseWidget> createState() => _SafePulseWidgetState();
}

class _SafePulseWidgetState extends State<SafePulseWidget> {
  late SafePulseModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  bool _checkedIn = false;
  bool _loading = false;
  DateTime? _lastCheckin;
  Map<String, String> _contact = {};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SafePulseModel());
    _checkSetupAndLoad();
  }

  Future<void> _checkSetupAndLoad() async {
    final isSetup = await SafePulseService.isSetupDone();
    if (!isSetup) {
      // Redirect to setup first time
      await Future.delayed(Duration(milliseconds: 100));
      if (mounted) {
        context.pushReplacementNamed('SafePulseSetup');
      }
      return;
    }
    await _load();
  }

  Future<void> _load() async {
    final last = await SafePulseService.getLastCheckin();
    final checkedIn = await SafePulseService.hasCheckedInToday();
    final contact = await SafePulseService.getContact();
    setState(() {
      _lastCheckin = last;
      _checkedIn = checkedIn;
      _contact = contact;
    });
    // Check if we need to alert
    await SafePulseService.checkAndAlertIfMissed();
  }

  Future<void> _doCheckin() async {
    setState(() => _loading = true);
    await SafePulseService.checkIn();
    await _load();
    setState(() => _loading = false);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ Check-in recorded! Stay safe.'),
        backgroundColor: Color(0xFF2ECC71),
        behavior: SnackBarBehavior.floating,
      ),
    );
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
        title: Text('SafePulse',
            style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: FlutterFlowTheme.of(context).primaryText)),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.settings_outlined,
                color: FlutterFlowTheme.of(context).primaryText),
            onPressed: () => context.pushNamed('SafePulseSetup'),
          ),
        ],
      ),
      body: SafeArea(
        top: true,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              // Status card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _checkedIn
                        ? [Color(0xFFD5F5E3), Color(0xFFABEBC6)]
                        : [Color(0xFFFDEBD0), Color(0xFFF8C471)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Icon(
                      _checkedIn
                          ? Icons.check_circle_rounded
                          : Icons.warning_amber_rounded,
                      size: 64,
                      color: _checkedIn
                          ? Color(0xFF27AE60)
                          : Color(0xFFE67E22),
                    ),
                    SizedBox(height: 12),
                    Text(
                      _checkedIn ? 'You\'re checked in!' : 'Check-in needed',
                      style: GoogleFonts.inter(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: _checkedIn
                            ? Color(0xFF1E8449)
                            : Color(0xFF784212),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      _lastCheckin != null
                          ? 'Last check-in: ${_formatTime(_lastCheckin!)}'
                          : 'No check-in recorded yet',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: _checkedIn
                            ? Color(0xFF1E8449)
                            : Color(0xFF784212),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32),
              // Big check-in button
              GestureDetector(
                onTap: _loading ? null : _doCheckin,
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF2ECC71),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x552ECC71),
                        blurRadius: 30,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  child: _loading
                      ? Center(child: CircularProgressIndicator(color: Colors.white))
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.favorite_rounded,
                                color: Colors.white, size: 48),
                            SizedBox(height: 8),
                            Text(
                              "I'm Okay",
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              SizedBox(height: 32),
              // Contact card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: FlutterFlowTheme.of(context).alternate,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.contact_emergency_outlined,
                            color: Color(0xFF2ECC71), size: 20),
                        SizedBox(width: 8),
                        Text('Emergency Contact',
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: FlutterFlowTheme.of(context).primaryText)),
                      ],
                    ),
                    SizedBox(height: 10),
                    _contactRow(Icons.person_outline, _contact['contactName'] ?? '-'),
                    _contactRow(Icons.email_outlined, _contact['email'] ?? '-'),
                    _contactRow(Icons.phone_outlined, _contact['phone'] ?? '-'),
                  ],
                ),
              ),
              SizedBox(height: 16),
              // Info card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: FlutterFlowTheme.of(context).alternate,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('How SafePulse works',
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: FlutterFlowTheme.of(context).primaryText)),
                    SizedBox(height: 12),
                    _infoRow(Icons.touch_app_rounded,
                        'Tap "I\'m Okay" once every 24 hours'),
                    _infoRow(Icons.notifications_active_rounded,
                        'If 48 hours pass without check-in, your emergency contact is alerted'),
                    _infoRow(Icons.edit_outlined,
                        'Tap the settings icon above to change your contact'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Color(0xFF2ECC71)),
          SizedBox(width: 10),
          Expanded(
            child: Text(text,
                style: GoogleFonts.inter(
                    fontSize: 13,
                    color: FlutterFlowTheme.of(context).secondaryText)),
          ),
        ],
      ),
    );
  }

  Widget _contactRow(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 16,
              color: FlutterFlowTheme.of(context).secondaryText),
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

  String _formatTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hrs ago';
    return '${diff.inDays} days ago';
  }
}
