import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/dailogs/booking_confirmed/booking_confirmed_widget.dart';
import '/pages/dailogs/paymnet_bottom_sheet/paymnet_bottom_sheet_widget.dart';
import 'dart:ui';
import 'payment_docters_widget.dart' show PaymentDoctersWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PaymentDoctersModel extends FlutterFlowModel<PaymentDoctersWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Appbar component.
  late AppbarModel appbarModel;

  @override
  void initState(BuildContext context) {
    appbarModel = createModel(context, () => AppbarModel());
  }

  @override
  void dispose() {
    appbarModel.dispose();
  }
}
