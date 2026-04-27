import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/diognostic_com/diognostic_com_widget.dart';
import '/pages/componets/row_componet/row_componet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'diagnostic_comoponet_widget.dart' show DiagnosticComoponetWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DiagnosticComoponetModel
    extends FlutterFlowModel<DiagnosticComoponetWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for RowComponet component.
  late RowComponetModel rowComponetModel1;
  // Models for DiognosticCom dynamic component.
  late FlutterFlowDynamicModels<DiognosticComModel> diognosticComModels1;
  // Model for RowComponet component.
  late RowComponetModel rowComponetModel2;
  // Model for RowComponet component.
  late RowComponetModel rowComponetModel3;
  // Models for DiognosticCom dynamic component.
  late FlutterFlowDynamicModels<DiognosticComModel> diognosticComModels2;

  @override
  void initState(BuildContext context) {
    rowComponetModel1 = createModel(context, () => RowComponetModel());
    diognosticComModels1 = FlutterFlowDynamicModels(() => DiognosticComModel());
    rowComponetModel2 = createModel(context, () => RowComponetModel());
    rowComponetModel3 = createModel(context, () => RowComponetModel());
    diognosticComModels2 = FlutterFlowDynamicModels(() => DiognosticComModel());
  }

  @override
  void dispose() {
    rowComponetModel1.dispose();
    diognosticComModels1.dispose();
    rowComponetModel2.dispose();
    rowComponetModel3.dispose();
    diognosticComModels2.dispose();
  }
}
