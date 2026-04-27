import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/services/gemini_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'prescription_reader_model.dart';
export 'prescription_reader_model.dart';

class PrescriptionReaderWidget extends StatefulWidget {
  const PrescriptionReaderWidget({super.key});

  static String routeName = 'PrescriptionReader';
  static String routePath = '/prescriptionReader';

  @override
  State<PrescriptionReaderWidget> createState() => _PrescriptionReaderWidgetState();
}

class _PrescriptionReaderWidgetState extends State<PrescriptionReaderWidget> {
  late PrescriptionReaderModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  File? _selectedImage;
  bool _analyzing = false;
  Map<String, dynamic>? _result;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrescriptionReaderModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 85);
    if (picked != null) {
      setState(() {
        _selectedImage = File(picked.path);
        _result = null;
        _errorMessage = null;
      });
    }
  }

  Future<void> _analyzeImage() async {
    if (_selectedImage == null) return;
    setState(() {
      _analyzing = true;
      _errorMessage = null;
    });

    try {
      final result = await GeminiService.analyzePrescriptionImage(_selectedImage!);
      setState(() {
        _result = result;
        _analyzing = false;
      });
    } catch (e) {
      // Show simple, friendly error - hide the technical details
      String userMsg = 'Could not read this document clearly. Please try:\n'
          '• Better lighting\n'
          '• Hold the camera steady\n'
          '• Make sure all text is in frame\n'
          '• Avoid shadows and glare';
      setState(() {
        _errorMessage = userMsg;
        _analyzing = false;
      });
    }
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
          title: Text('Rx Reader',
              style: GoogleFonts.inter(
                  fontSize: 20,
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
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFE8F4FD), Color(0xFFD6EAF8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.document_scanner_outlined,
                          color: Color(0xFF2980B9), size: 32),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('AI Prescription & Report Analyser',
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Color(0xFF1A5276))),
                            SizedBox(height: 4),
                            Text(
                                'Upload handwritten prescriptions, blood reports, ECG, or any medical document',
                                style: GoogleFonts.inter(
                                    fontSize: 12, color: Color(0xFF2E86C1))),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                // Image upload area
                GestureDetector(
                  onTap: () => _showImageSourceSheet(),
                  child: Container(
                    width: double.infinity,
                    height: _selectedImage != null ? 240 : 180,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _selectedImage != null
                            ? Color(0xFF2980B9)
                            : FlutterFlowTheme.of(context).alternate,
                        width: 2,
                      ),
                    ),
                    child: _selectedImage != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.file(_selectedImage!,
                                fit: BoxFit.cover, width: double.infinity))
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_photo_alternate_outlined,
                                  size: 48,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText),
                              SizedBox(height: 12),
                              Text('Tap to upload prescription or report',
                                  style: GoogleFonts.inter(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      fontSize: 14)),
                              SizedBox(height: 4),
                              Text('Camera • Gallery',
                                  style: GoogleFonts.inter(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      fontSize: 12)),
                            ],
                          ),
                  ),
                ),
                if (_selectedImage != null) ...[
                  SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => _showImageSourceSheet(),
                    icon: Icon(Icons.refresh_rounded, size: 16),
                    label: Text('Change Image'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: FlutterFlowTheme.of(context).primaryText,
                      minimumSize: Size(double.infinity, 40),
                    ),
                  ),
                ],
                SizedBox(height: 20),
                FFButtonWidget(
                  onPressed: (_selectedImage == null || _analyzing)
                      ? null
                      : _analyzeImage,
                  text: _analyzing ? 'Analysing with AI...' : 'Analyse Document',
                  icon: _analyzing
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white))
                      : Icon(Icons.psychology_outlined,
                          size: 18, color: Colors.white),
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 52,
                    color: _selectedImage == null
                        ? FlutterFlowTheme.of(context).alternate
                        : Color(0xFF2980B9),
                    textStyle: GoogleFonts.inter(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16),
                    borderRadius: BorderRadius.circular(12),
                    elevation: 0,
                  ),
                ),
                if (_errorMessage != null) ...[
                  SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Color(0xFFFDEDEC),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Color(0xFFE74C3C)),
                    ),
                    child: Text(_errorMessage!,
                        style: GoogleFonts.inter(
                            color: Color(0xFFC0392B), fontSize: 13)),
                  ),
                ],
                if (_result != null) ...[
                  SizedBox(height: 24),
                  _buildResults(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Analysis Results',
            style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: FlutterFlowTheme.of(context).primaryText)),
        SizedBox(height: 8),
        if (_result!['_partial'] == true)
          Container(
            margin: EdgeInsets.only(bottom: 12),
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Color(0xFFFEF5E7),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0xFFF39C12).withOpacity(0.4)),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, size: 16, color: Color(0xFFD35400)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                      'This document was hard to read. Some details may be incomplete - please verify with your doctor.',
                      style: GoogleFonts.inter(
                          fontSize: 11, color: Color(0xFFD35400))),
                ),
              ],
            ),
          ),
        SizedBox(height: 8),
        if (_result!['summary'] != null &&
            (_result!['summary'] as String).trim().isNotEmpty)
          _resultCard(
            icon: Icons.summarize_outlined,
            title: 'Summary',
            color: Color(0xFF8E44AD),
            bgColor: Color(0xFFF5EEF8),
            child: Text(_result!['summary'],
                style: GoogleFonts.inter(
                    fontSize: 14,
                    color: FlutterFlowTheme.of(context).primaryText)),
          ),
        SizedBox(height: 12),
        if (_result!['diagnosis'] != null &&
            (_result!['diagnosis'] as String).trim().isNotEmpty)
          _resultCard(
            icon: Icons.medical_information_outlined,
            title: 'Condition / Diagnosis',
            color: Color(0xFF2980B9),
            bgColor: Color(0xFFEBF5FB),
            child: Text(_result!['diagnosis'],
                style: GoogleFonts.inter(
                    fontSize: 14,
                    color: FlutterFlowTheme.of(context).primaryText)),
          ),
        SizedBox(height: 12),
        if (_result!['doctorNotes'] != null &&
            (_result!['doctorNotes'] as String).trim().isNotEmpty)
          _resultCard(
            icon: Icons.notes_rounded,
            title: 'Doctor\'s Notes (in simple language)',
            color: Color(0xFF16A085),
            bgColor: Color(0xFFE8F8F5),
            child: Text(_result!['doctorNotes'],
                style: GoogleFonts.inter(
                    fontSize: 14,
                    color: FlutterFlowTheme.of(context).primaryText)),
          ),
        SizedBox(height: 12),
        if (_result!['medicines'] != null &&
            (_result!['medicines'] as List).isNotEmpty)
          _resultCard(
            icon: Icons.medication_outlined,
            title: 'Medicine Schedule',
            color: Color(0xFFE67E22),
            bgColor: Color(0xFFFEF9E7),
            child: _buildMedicineTable(_result!['medicines']),
          ),
        SizedBox(height: 12),
        if (_result!['labResults'] != null &&
            (_result!['labResults'] as List).isNotEmpty)
          _resultCard(
            icon: Icons.science_outlined,
            title: 'Lab Test Results',
            color: Color(0xFFE74C3C),
            bgColor: Color(0xFFFDEDEC),
            child: _buildLabTable(_result!['labResults']),
          ),
        SizedBox(height: 12),
        if (_result!['urgencyNote'] != null &&
            (_result!['urgencyNote'] as String).trim().isNotEmpty)
          _resultCard(
            icon: Icons.warning_amber_rounded,
            title: 'Important Note',
            color: Color(0xFFE74C3C),
            bgColor: Color(0xFFFDEDEC),
            child: Text(_result!['urgencyNote'],
                style: GoogleFonts.inter(
                    fontSize: 14, fontWeight: FontWeight.w500,
                    color: Color(0xFFC0392B))),
          ),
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
                  'This AI analysis is informational only. Always consult your doctor for medical decisions.',
                  style: GoogleFonts.inter(
                      fontSize: 11,
                      color: FlutterFlowTheme.of(context).secondaryText),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _resultCard({
    required IconData icon,
    required String title,
    required Color color,
    required Color bgColor,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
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
              Expanded(
                child: Text(title,
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold, fontSize: 14, color: color)),
              ),
            ],
          ),
          SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildMedicineTable(List medicines) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: Color(0xFFE67E22).withOpacity(0.15),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            children: [
              Expanded(flex: 3, child: Text('Medicine', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 12))),
              Expanded(flex: 2, child: Text('Dosage', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 12))),
              Expanded(flex: 3, child: Text('When to Take', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 12))),
            ],
          ),
        ),
        SizedBox(height: 4),
        ...medicines.map<Widget>((med) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: Text(med['name']?.toString() ?? '', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500))),
                    Expanded(flex: 2, child: Text(med['dosage']?.toString() ?? '', style: GoogleFonts.inter(fontSize: 13))),
                    Expanded(flex: 3, child: Text(med['timing']?.toString() ?? '', style: GoogleFonts.inter(fontSize: 13))),
                  ],
                ),
                if (med['purpose'] != null && (med['purpose'] as String).isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 2, left: 4),
                    child: Text('Purpose: ${med['purpose']}',
                        style: GoogleFonts.inter(
                            fontSize: 11, color: Color(0xFF555555))),
                  ),
                Divider(height: 10, thickness: 0.5),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildLabTable(List labs) {
    return Column(
      children: labs.map<Widget>((lab) {
        return Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(lab['testName']?.toString() ?? '',
                  style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13)),
              SizedBox(height: 4),
              Text('Value: ${lab['value'] ?? 'N/A'}  |  Normal: ${lab['normalRange'] ?? 'N/A'}',
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      color: FlutterFlowTheme.of(context).secondaryText)),
              if (lab['interpretation'] != null)
                Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Text(lab['interpretation'],
                      style: GoogleFonts.inter(
                          fontSize: 12, color: Color(0xFFE74C3C))),
                ),
              Divider(),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _showImageSourceSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Choose Image Source',
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: FlutterFlowTheme.of(context).primaryText)),
            SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.camera_alt_rounded, color: Color(0xFF2980B9)),
              title: Text('Take a Photo',
                  style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(ctx);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library_rounded, color: Color(0xFF2980B9)),
              title: Text('Choose from Gallery',
                  style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
              onTap: () {
                Navigator.pop(ctx);
                _pickImage(ImageSource.gallery);
              },
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
