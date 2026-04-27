import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/componets/p_componet/p_componet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'oral_body_care_widget.dart' show OralBodyCareWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OralBodyCareModel extends FlutterFlowModel<OralBodyCareWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Appbar component.
  late AppbarModel appbarModel;
  // Models for PComponet dynamic component.
  late FlutterFlowDynamicModels<PComponetModel> pComponetModels;

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
    pComponetModels = FlutterFlowDynamicModels(() => PComponetModel());
  }

  @override
  void dispose() {
    appbarModel.dispose();
    pComponetModels.dispose();
  }
}
