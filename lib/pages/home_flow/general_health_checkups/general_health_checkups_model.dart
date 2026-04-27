import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/componets/diognostic_com/diognostic_com_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'general_health_checkups_widget.dart' show GeneralHealthCheckupsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class GeneralHealthCheckupsModel
    extends FlutterFlowModel<GeneralHealthCheckupsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Appbar component.
  late AppbarModel appbarModel;
  // Models for DiognosticCom dynamic component.
  late FlutterFlowDynamicModels<DiognosticComModel> diognosticComModels;

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
    diognosticComModels = FlutterFlowDynamicModels(() => DiognosticComModel());
  }

  @override
  void dispose() {
    appbarModel.dispose();
    diognosticComModels.dispose();
  }
}
