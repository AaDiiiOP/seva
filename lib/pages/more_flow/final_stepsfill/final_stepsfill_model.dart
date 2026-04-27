import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/dailogs/medicineaddedsuccessfully/medicineaddedsuccessfully_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'final_stepsfill_widget.dart' show FinalStepsfillWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FinalStepsfillModel extends FlutterFlowModel<FinalStepsfillWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Appbar component.
  late AppbarModel appbarModel;

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
  }

  @override
  void dispose() {
    appbarModel.dispose();
  }
}
