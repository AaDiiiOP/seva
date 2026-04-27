import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/p1/p1_widget.dart';
import '/pages/componets/p2/p2_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'pharmacy_detail_page_widget.dart' show PharmacyDetailPageWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PharmacyDetailPageModel
    extends FlutterFlowModel<PharmacyDetailPageWidget> {
  ///  Local state fields for this page.

  int? select = 0;

  ///  State fields for stateful widgets in this page.

  // Model for p1 component.
  late P1Model p1Model;
  // Model for p2 component.
  late P2Model p2Model;

  @override
  void initState(BuildContext context) {
    p1Model = createModel(context, () => P1Model());
    p2Model = createModel(context, () => P2Model());
  }

  @override
  void dispose() {
    p1Model.dispose();
    p2Model.dispose();
  }
}
