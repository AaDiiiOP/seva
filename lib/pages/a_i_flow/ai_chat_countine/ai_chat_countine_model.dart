import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/a1/a1_widget.dart';
import '/pages/componets/a2/a2_widget.dart';
import '/pages/componets/a3/a3_widget.dart';
import '/pages/componets/a4/a4_widget.dart';
import '/pages/componets/a5/a5_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'ai_chat_countine_widget.dart' show AiChatCountineWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AiChatCountineModel extends FlutterFlowModel<AiChatCountineWidget> {
  ///  Local state fields for this page.

  List<String> list = ['Upper Leg', 'Lower Leg', 'Bone', 'Heart', 'Muscle'];
  void addToList(String item) => list.add(item);
  void removeFromList(String item) => list.remove(item);
  void removeAtIndexFromList(int index) => list.removeAt(index);
  void insertAtIndexInList(int index, String item) => list.insert(index, item);
  void updateListAtIndex(int index, Function(String) updateFn) =>
      list[index] = updateFn(list[index]);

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

  int? index = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Model for a1 component.
  late A1Model a1Model;
  // Model for a2 component.
  late A2Model a2Model;
  // Model for a3 component.
  late A3Model a3Model;
  // Model for a4 component.
  late A4Model a4Model;
  // Model for a5 component.
  late A5Model a5Model;

  @override
  void initState(BuildContext context) {
    a1Model = createModel(context, () => A1Model());
    a2Model = createModel(context, () => A2Model());
    a3Model = createModel(context, () => A3Model());
    a4Model = createModel(context, () => A4Model());
    a5Model = createModel(context, () => A5Model());
  }

  @override
  void dispose() {
    a1Model.dispose();
    a2Model.dispose();
    a3Model.dispose();
    a4Model.dispose();
    a5Model.dispose();
  }
}
