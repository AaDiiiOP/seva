import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/dailogs/choose_dosage/choose_dosage_widget.dart';
import 'dart:ui';
import 'medicine_widget.dart' show MedicineWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MedicineModel extends FlutterFlowModel<MedicineWidget> {
  ///  Local state fields for this component.

  List<String> medicineList = [
    'Headache',
    'Fever',
    'Diabetes',
    'Other',
    'Don’t Know',
    'Don’t want to indicate'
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
