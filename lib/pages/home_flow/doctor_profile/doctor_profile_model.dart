import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/componets/docter1/docter1_widget.dart';
import '/pages/componets/doctor2/doctor2_widget.dart';
import '/pages/componets/doctors3/doctors3_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'doctor_profile_widget.dart' show DoctorProfileWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DoctorProfileModel extends FlutterFlowModel<DoctorProfileWidget> {
  ///  Local state fields for this page.

  int? select = 0;

  int? tselect = 0;

  ///  State fields for stateful widgets in this page.

  // Model for Appbar component.
  late AppbarModel appbarModel;
  // Model for Docter1 component.
  late Docter1Model docter1Model;
  // Model for Doctor2 component.
  late Doctor2Model doctor2Model;
  // Model for Doctors3 component.
  late Doctors3Model doctors3Model;
  // State field(s) for Calendar widget.
  DateTimeRange? calendarSelectedDay;

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
    docter1Model = createModel(context, () => Docter1Model());
    doctor2Model = createModel(context, () => Doctor2Model());
    doctors3Model = createModel(context, () => Doctors3Model());
    calendarSelectedDay = DateTimeRange(
      start: DateTime.now().startOfDay,
      end: DateTime.now().endOfDay,
    );
  }

  @override
  void dispose() {
    appbarModel.dispose();
    docter1Model.dispose();
    doctor2Model.dispose();
    doctors3Model.dispose();
  }
}
