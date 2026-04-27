import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/p_componet/p_componet_widget.dart';
import '/pages/componets/row_componet/row_componet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'p1_widget.dart' show P1Widget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class P1Model extends FlutterFlowModel<P1Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for RowComponet component.
  late RowComponetModel rowComponetModel;
  // Models for PComponet dynamic component.
  late FlutterFlowDynamicModels<PComponetModel> pComponetModels;

  @override
  void initState(BuildContext context) {
    rowComponetModel = createModel(context, () => RowComponetModel());
    pComponetModels = FlutterFlowDynamicModels(() => PComponetModel());
  }

  @override
  void dispose() {
    rowComponetModel.dispose();
    pComponetModels.dispose();
  }
}
