import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/services/auth_service.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'profile_model.dart';
export 'profile_model.dart';

class ProfileWidget extends StatefulWidget {
  const ProfileWidget({super.key});

  static String routeName = 'profile';
  static String routePath = '/profile';

  @override
  State<ProfileWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfileWidget> {
  late ProfileModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  Map<String, dynamic>? _profile;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileModel());
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final p = await AuthService.getUserProfile();
    setState(() {
      _profile = p;
      _loading = false;
    });
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<void> _signOut() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Sign Out',
            style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to sign out?',
            style: GoogleFonts.inter()),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Sign Out',
                  style: TextStyle(color: Color(0xFFE74C3C)))),
        ],
      ),
    );
    if (confirm == true) {
      await AuthService.signOut();
      if (!mounted) return;
      context.goNamed(SignInWidget.routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService.currentUser;
    final name = _profile?['fullName']?.toString() ??
        user?.displayName ??
        'User';
    final email = _profile?['email']?.toString() ?? user?.email ?? '';
    final phone = _profile?['phone']?.toString() ?? '';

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
        title: Text('Profile',
            style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: FlutterFlowTheme.of(context).primaryText)),
        elevation: 0,
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator(color: Color(0xFF2980B9)))
          : SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header card (no photo - just name initial)
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF2980B9), Color(0xFF6DD5FA)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              name.isNotEmpty ? name[0].toUpperCase() : 'U',
                              style: GoogleFonts.inter(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(name,
                                    style: GoogleFonts.inter(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white)),
                                SizedBox(height: 4),
                                Text(email,
                                    style: GoogleFonts.inter(
                                        fontSize: 13, color: Colors.white.withOpacity(0.9))),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24),

                    // Contact info
                    _sectionHeader('Contact Information'),
                    SizedBox(height: 10),
                    _infoTile(Icons.email_outlined, 'Email', email),
                    if (phone.isNotEmpty)
                      _infoTile(Icons.phone_outlined, 'Phone', phone),

                    SizedBox(height: 24),

                    // Actions
                    _sectionHeader('Account'),
                    SizedBox(height: 10),
                    _actionTile(
                      icon: Icons.lock_outline,
                      label: 'Change Password',
                      onTap: () => context.pushNamed(ChangePasswordWidget.routeName),
                    ),
                    _actionTile(
                      icon: Icons.receipt_long_outlined,
                      label: 'Transaction History',
                      onTap: () => context.pushNamed(TransectionHistoryWidget.routeName),
                    ),
                    _actionTile(
                      icon: Icons.settings_outlined,
                      label: 'Settings',
                      onTap: () => context.pushNamed(SettingsWidget.routeName),
                    ),
                    _actionTile(
                      icon: Icons.help_outline,
                      label: 'FAQ',
                      onTap: () => context.pushNamed(FaqWidget.routeName),
                    ),
                    _actionTile(
                      icon: Icons.info_outline,
                      label: 'About Us',
                      onTap: () => context.pushNamed(AboutusWidget.routeName),
                    ),
                    SizedBox(height: 20),
                    _actionTile(
                      icon: Icons.logout,
                      label: 'Sign Out',
                      iconColor: Color(0xFFE74C3C),
                      textColor: Color(0xFFE74C3C),
                      onTap: _signOut,
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _sectionHeader(String text) {
    return Text(text,
        style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: FlutterFlowTheme.of(context).secondaryText));
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: FlutterFlowTheme.of(context).alternate),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Color(0xFF2980B9)),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: GoogleFonts.inter(
                      fontSize: 11,
                      color: FlutterFlowTheme.of(context).secondaryText)),
              SizedBox(height: 2),
              Text(value,
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: FlutterFlowTheme.of(context).primaryText)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _actionTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? iconColor,
    Color? textColor,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        margin: EdgeInsets.only(bottom: 6),
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: iconColor ?? Color(0xFF2980B9)),
            SizedBox(width: 14),
            Expanded(
              child: Text(label,
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: textColor ?? FlutterFlowTheme.of(context).primaryText)),
            ),
            Icon(Icons.chevron_right,
                size: 20,
                color: FlutterFlowTheme.of(context).secondaryText),
          ],
        ),
      ),
    );
  }
}
