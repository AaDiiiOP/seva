import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/dailogs/takebeforeoraftermeals/takebeforeoraftermeals_widget.dart';
import 'dart:ui';
import 'howmanyunitesdoyouhave_widget.dart' show HowmanyunitesdoyouhaveWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HowmanyunitesdoyouhaveModel
    extends FlutterFlowModel<HowmanyunitesdoyouhaveWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
