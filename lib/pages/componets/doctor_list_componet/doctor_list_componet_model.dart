import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/main_componets/main_componets_widget.dart';
import '/pages/componets/row_componet/row_componet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'doctor_list_componet_widget.dart' show DoctorListComponetWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DoctorListComponetModel
    extends FlutterFlowModel<DoctorListComponetWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for RowComponet component.
  late RowComponetModel rowComponetModel1;
  // Model for RowComponet component.
  late RowComponetModel rowComponetModel2;
  // Models for MainComponets dynamic component.
  late FlutterFlowDynamicModels<MainComponetsModel> mainComponetsModels;

  @override
  void initState(BuildContext context) {
    rowComponetModel1 = createModel(context, () => RowComponetModel());
    rowComponetModel2 = createModel(context, () => RowComponetModel());
    mainComponetsModels = FlutterFlowDynamicModels(() => MainComponetsModel());
  }

  @override
  void dispose() {
    rowComponetModel1.dispose();
    rowComponetModel2.dispose();
    mainComponetsModels.dispose();
  }
}
