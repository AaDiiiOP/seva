import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'a5_widget.dart' show A5Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class A5Model extends FlutterFlowModel<A5Widget> {
  ///  Local state fields for this component.

  List<String> other = [
    'Cough',
    'Dizziness',
    'Shortness of Breath',
    'Skin Rash',
    'Nausea'
  ];
  void addToOther(String item) => other.add(item);
  void removeFromOther(String item) => other.remove(item);
  void removeAtIndexFromOther(int index) => other.removeAt(index);
  void insertAtIndexInOther(int index, String item) =>
      other.insert(index, item);
  void updateOtherAtIndex(int index, Function(String) updateFn) =>
      other[index] = updateFn(other[index]);

  int? select = 0;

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
