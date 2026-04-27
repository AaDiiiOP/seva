import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/bottom_flow/diagnostic_comoponet/diagnostic_comoponet_widget.dart';
import '/pages/bottom_flow/home_componet/home_componet_widget.dart';
import '/pages/bottom_flow/more_compoents/more_compoents_widget.dart';
import '/pages/bottom_flow/pharmacy_comopnet/pharmacy_comopnet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'home_main_page_widget.dart' show HomeMainPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeMainPageModel extends FlutterFlowModel<HomeMainPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for HomeComponet component.
  late HomeComponetModel homeComponetModel;
  // Model for PharmacyComopnet component.
  late PharmacyComopnetModel pharmacyComopnetModel;
  // Model for DiagnosticComoponet component.
  late DiagnosticComoponetModel diagnosticComoponetModel;
  // Model for MoreCompoents component.
  late MoreCompoentsModel moreCompoentsModel;

  @override
  void initState(BuildContext context) {
    homeComponetModel = createModel(context, () => HomeComponetModel());
    pharmacyComopnetModel = createModel(context, () => PharmacyComopnetModel());
    diagnosticComoponetModel =
        createModel(context, () => DiagnosticComoponetModel());
    moreCompoentsModel = createModel(context, () => MoreCompoentsModel());
  }

  @override
  void dispose() {
    homeComponetModel.dispose();
    pharmacyComopnetModel.dispose();
    diagnosticComoponetModel.dispose();
    moreCompoentsModel.dispose();
  }
}
