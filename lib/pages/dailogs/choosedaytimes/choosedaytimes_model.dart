import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'choosedaytimes_widget.dart' show ChoosedaytimesWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChoosedaytimesModel extends FlutterFlowModel<ChoosedaytimesWidget> {
  ///  Local state fields for this component.

  List<String> medicineList = [
    'Once a day',
    'Twice a day',
    '3 times a day',
    'Every 1 hours'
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
