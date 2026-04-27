import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/doctor_list_componet/doctor_list_componet_widget.dart';
import 'dart:ui';
import 'explore_widget.dart' show ExploreWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ExploreModel extends FlutterFlowModel<ExploreWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for DoctorListComponet component.
  late DoctorListComponetModel doctorListComponetModel;

  @override
  void initState(BuildContext context) {
    doctorListComponetModel =
        createModel(context, () => DoctorListComponetModel());
  }

  @override
  void dispose() {
    doctorListComponetModel.dispose();
  }
}
