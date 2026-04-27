import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/dailogs/medicine/medicine_widget.dart';
import 'dart:ui';
import 'create_reminder_widget.dart' show CreateReminderWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CreateReminderModel extends FlutterFlowModel<CreateReminderWidget> {
  ///  Local state fields for this page.

  List<String> remindertype = ['Medicines', 'Appointment '];
  void addToRemindertype(String item) => remindertype.add(item);
  void removeFromRemindertype(String item) => remindertype.remove(item);
  void removeAtIndexFromRemindertype(int index) => remindertype.removeAt(index);
  void insertAtIndexInRemindertype(int index, String item) =>
      remindertype.insert(index, item);
  void updateRemindertypeAtIndex(int index, Function(String) updateFn) =>
      remindertype[index] = updateFn(remindertype[index]);

  int? select = 0;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for Appbar component.
  late AppbarModel appbarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter valid name of medicine';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
    textControllerValidator = _textControllerValidator;
  }

  @override
  void dispose() {
    appbarModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
