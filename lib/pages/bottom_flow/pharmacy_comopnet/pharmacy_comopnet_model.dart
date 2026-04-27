import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/p_componet/p_componet_widget.dart';
import '/pages/componets/row_componet/row_componet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'pharmacy_comopnet_widget.dart' show PharmacyComopnetWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PharmacyComopnetModel extends FlutterFlowModel<PharmacyComopnetWidget> {
  ///  Local state fields for this component.

  List<String> pharmacyList = ['All Items', 'Medicines', 'Women\'s Care'];
  void addToPharmacyList(String item) => pharmacyList.add(item);
  void removeFromPharmacyList(String item) => pharmacyList.remove(item);
  void removeAtIndexFromPharmacyList(int index) => pharmacyList.removeAt(index);
  void insertAtIndexInPharmacyList(int index, String item) =>
      pharmacyList.insert(index, item);
  void updatePharmacyListAtIndex(int index, Function(String) updateFn) =>
      pharmacyList[index] = updateFn(pharmacyList[index]);

  int? selectP = 0;

  ///  State fields for stateful widgets in this component.

  // Model for RowComponet component.
  late RowComponetModel rowComponetModel1;
  // Models for PComponet dynamic component.
  late FlutterFlowDynamicModels<PComponetModel> pComponetModels1;
  // Model for RowComponet component.
  late RowComponetModel rowComponetModel2;
  // Models for PComponet dynamic component.
  late FlutterFlowDynamicModels<PComponetModel> pComponetModels2;
  // Model for RowComponet component.
  late RowComponetModel rowComponetModel3;
  // Models for PComponet dynamic component.
  late FlutterFlowDynamicModels<PComponetModel> pComponetModels3;

  @override
  void initState(BuildContext context) {
    rowComponetModel1 = createModel(context, () => RowComponetModel());
    pComponetModels1 = FlutterFlowDynamicModels(() => PComponetModel());
    rowComponetModel2 = createModel(context, () => RowComponetModel());
    pComponetModels2 = FlutterFlowDynamicModels(() => PComponetModel());
    rowComponetModel3 = createModel(context, () => RowComponetModel());
    pComponetModels3 = FlutterFlowDynamicModels(() => PComponetModel());
  }

  @override
  void dispose() {
    rowComponetModel1.dispose();
    pComponetModels1.dispose();
    rowComponetModel2.dispose();
    pComponetModels2.dispose();
    rowComponetModel3.dispose();
    pComponetModels3.dispose();
  }
}
