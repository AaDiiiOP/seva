import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'a3_widget.dart' show A3Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class A3Model extends FlutterFlowModel<A3Widget> {
  ///  Local state fields for this component.

  List<String> list = ['Upper Leg', 'Lower Leg', 'Bone', 'Heart', 'Muscle'];
  void addToList(String item) => list.add(item);
  void removeFromList(String item) => list.remove(item);
  void removeAtIndexFromList(int index) => list.removeAt(index);
  void insertAtIndexInList(int index, String item) => list.insert(index, item);
  void updateListAtIndex(int index, Function(String) updateFn) =>
      list[index] = updateFn(list[index]);

  int? select = 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
