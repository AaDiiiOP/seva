import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/dailogs/choosedaytimes/choosedaytimes_widget.dart';
import 'dart:ui';
import 'choose_medicine_strength_widget.dart' show ChooseMedicineStrengthWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChooseMedicineStrengthModel
    extends FlutterFlowModel<ChooseMedicineStrengthWidget> {
  ///  Local state fields for this component.

  List<String> medicineList = ['10 mg', '25 mg', '0.5 ml', '500 mg', '100 ml'];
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
