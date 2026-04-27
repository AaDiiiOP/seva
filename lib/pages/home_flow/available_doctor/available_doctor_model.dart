import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/componets/main_componets/main_componets_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'available_doctor_widget.dart' show AvailableDoctorWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AvailableDoctorModel extends FlutterFlowModel<AvailableDoctorWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Appbar component.
  late AppbarModel appbarModel;
  // Models for MainComponets dynamic component.
  late FlutterFlowDynamicModels<MainComponetsModel> mainComponetsModels;

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
    mainComponetsModels = FlutterFlowDynamicModels(() => MainComponetsModel());
  }

  @override
  void dispose() {
    appbarModel.dispose();
    mainComponetsModels.dispose();
  }
}
