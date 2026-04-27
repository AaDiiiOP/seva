import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'takebeforeoraftermeals_widget.dart' show TakebeforeoraftermealsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TakebeforeoraftermealsModel
    extends FlutterFlowModel<TakebeforeoraftermealsWidget> {
  ///  Local state fields for this component.

  List<String> medicineList = [
    'Before eating',
    'After eating',
    'While eating',
    'Doesn’t eating'
  ];
  void addToMedicineList(String item) => medicineList.add(item);
  void removeFromMedicineList(String item) => medicineList.remove(item);
  void removeAtIndexFromMedicineList(int index) => medicineList.removeAt(index);
  void insertAtIndexInMedicineList(int index, String item) =>
      medicineList.insert(index, item);
  void updateMedicineListAtIndex(int index, Function(String) updateFn) =>
      medicineList[index] = updateFn(medicineList[index]);

  int? select = 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
