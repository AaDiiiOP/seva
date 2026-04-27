import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/dailogs/paymnet_bottom_sheet/paymnet_bottom_sheet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'selectpaymentmethod_widget.dart' show SelectpaymentmethodWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SelectpaymentmethodModel
    extends FlutterFlowModel<SelectpaymentmethodWidget> {
  ///  Local state fields for this page.

  int? select = 0;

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
