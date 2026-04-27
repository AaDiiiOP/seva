import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/dailogs/setremindertime/setremindertime_widget.dart';
import 'dart:ui';
import 'create_reminders_widget.dart' show CreateRemindersWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CreateRemindersModel extends FlutterFlowModel<CreateRemindersWidget> {
  ///  Local state fields for this page.

  List<String> list = ['Medicines', 'Appointment'];
  void addToList(String item) => list.add(item);
  void removeFromList(String item) => list.remove(item);
  void removeAtIndexFromList(int index) => list.removeAt(index);
  void insertAtIndexInList(int index, String item) => list.insert(index, item);
  void updateListAtIndex(int index, Function(String) updateFn) =>
      list[index] = updateFn(list[index]);

  int? select = 0;

  List<String> clist = ['Daily', 'Weekly', 'Monthly', 'Custom'];
  void addToClist(String item) => clist.add(item);
  void removeFromClist(String item) => clist.remove(item);
  void removeAtIndexFromClist(int index) => clist.removeAt(index);
  void insertAtIndexInClist(int index, String item) =>
      clist.insert(index, item);
  void updateClistAtIndex(int index, Function(String) updateFn) =>
      clist[index] = updateFn(clist[index]);

  int? cselect = 0;

  ///  State fields for stateful widgets in this page.

  // Model for Appbar component.
  late AppbarModel appbarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {
    appbarModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
