import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/componets/diognostic_com/diognostic_com_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'blood_related_tests_model.dart';
export 'blood_related_tests_model.dart';

class BloodRelatedTestsWidget extends StatefulWidget {
  const BloodRelatedTestsWidget({super.key});

  static String routeName = 'Blood-RelatedTests';
  static String routePath = '/bloodRelatedTests';

  @override
  State<BloodRelatedTestsWidget> createState() =>
      _BloodRelatedTestsWidgetState();
}

class _BloodRelatedTestsWidgetState extends State<BloodRelatedTestsWidget> {
  late BloodRelatedTestsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BloodRelatedTestsModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              wrapWithModel(
                model: _model.appbarModel,
                updateCallback: () => safeSetState(() {}),
                child: AppbarWidget(
                  title: 'Blood-Related Tests',
                  navigateOntap: () async {
                    context.safePop();
                  },
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    0,
                    8.0,
                    0,
                    16.0,
                  ),
                  scrollDirection: Axis.vertical,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      child: Builder(
                        builder: (context) {
                          final generalHealthCheckups =
                              FFAppState().DiagnosticList.toList();

                          return Wrap(
                            spacing: 16.0,
                            runSpacing: 16.0,
                            alignment: WrapAlignment.start,
                            crossAxisAlignment: WrapCrossAlignment.start,
                            direction: Axis.horizontal,
                            runAlignment: WrapAlignment.start,
                            verticalDirection: VerticalDirection.down,
                            clipBehavior: Clip.none,
                            children:
                                List.generate(generalHealthCheckups.length,
                                    (generalHealthCheckupsIndex) {
                              final generalHealthCheckupsItem =
                                  generalHealthCheckups[
                                      generalHealthCheckupsIndex];
                              return wrapWithModel(
                                model: _model.diognosticComModels.getModel(
                                  generalHealthCheckupsIndex.toString(),
                                  generalHealthCheckupsIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: DiognosticComWidget(
                                  key: Key(
                                    'Keyafv_${generalHealthCheckupsIndex.toString()}',
                                  ),
                                  width: () {
                                    if (MediaQuery.sizeOf(context).width <
                                        810.0) {
                                      return ((MediaQuery.sizeOf(context)
                                                  .width -
                                              48) *
                                          1 /
                                          2);
                                    } else if ((MediaQuery.sizeOf(context)
                                                .width >=
                                            810.0) &&
                                        (MediaQuery.sizeOf(context).width <
                                            1280.0)) {
                                      return ((MediaQuery.sizeOf(context)
                                                  .width -
                                              80) *
                                          1 /
                                          4);
                                    } else if ((MediaQuery.sizeOf(context)
                                                .width >=
                                            1280.0) &&
                                        (MediaQuery.sizeOf(context).width <
                                            2560.0)) {
                                      return ((MediaQuery.sizeOf(context)
                                                  .width -
                                              112) *
                                          1 /
                                          6);
                                    } else {
                                      return ((MediaQuery.sizeOf(context)
                                                  .width -
                                              112) *
                                          1 /
                                          6);
                                    }
                                  }(),
                                  data: generalHealthCheckupsItem,
                                  ontapAdd: () async {
                                    context.pushNamed(
                                        DiagnosticCartWidget.routeName);
                                  },
                                ),
                              );
                            }),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
