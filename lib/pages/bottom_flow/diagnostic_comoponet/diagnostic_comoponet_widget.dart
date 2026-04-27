import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/diognostic_com/diognostic_com_widget.dart';
import '/pages/componets/row_componet/row_componet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'diagnostic_comoponet_model.dart';
export 'diagnostic_comoponet_model.dart';

class DiagnosticComoponetWidget extends StatefulWidget {
  const DiagnosticComoponetWidget({
    super.key,
    required this.data,
  });

  final DiagnosticModelStruct? data;

  @override
  State<DiagnosticComoponetWidget> createState() =>
      _DiagnosticComoponetWidgetState();
}

class _DiagnosticComoponetWidgetState extends State<DiagnosticComoponetWidget> {
  late DiagnosticComoponetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DiagnosticComoponetModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 16.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(0.0),
                  child: Image.asset(
                    'assets/images/Location-bule.png',
                    width: 24.0,
                    height: 24.0,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text(
                            'Delivery to',
                            maxLines: 1,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ],
                      ),
                      Text(
                        'Dehradun,India - 248009',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color:
                                  FlutterFlowTheme.of(context).neuralmidlight,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    context.pushNamed(CartWidget.routeName);
                  },
                  child: Container(
                    width: 52.0,
                    height: 52.0,
                    decoration: BoxDecoration(
                      color: Color(0xFFF7FBFE),
                      shape: BoxShape.circle,
                    ),
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(0.0),
                      child: Image.asset(
                        'assets/images/Cart.png',
                        width: 24.0,
                        height: 24.0,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ]
                  .divide(SizedBox(width: 12.0))
                  .addToStart(SizedBox(width: 20.0))
                  .addToEnd(SizedBox(width: 20.0)),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 16.0),
            child: InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                context.pushNamed(SearchPageWidget.routeName);
              },
              child: Container(
                width: double.infinity,
                height: 52.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).ghostWhite,
                  borderRadius: BorderRadius.circular(100.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(0.0),
                      child: Image.asset(
                        'assets/images/serch-.png',
                        width: 24.0,
                        height: 24.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Text(
                      'Search here...',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            fontSize: 16.0,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ]
                      .divide(SizedBox(width: 8.0))
                      .addToStart(SizedBox(width: 16.0))
                      .addToEnd(SizedBox(width: 16.0)),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              scrollDirection: Axis.vertical,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 16.0),
                  child: wrapWithModel(
                    model: _model.rowComponetModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: RowComponetWidget(
                      text: 'General Health Checkups',
                      viewAllText: 'ViewAll',
                      ontap: () async {
                        context
                            .pushNamed(GeneralHealthCheckupsWidget.routeName);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final genralhealthCheckups = FFAppState()
                          .DiagnosticList
                          .where((e) => e.generalHealthCheckups == true)
                          .toList();

                      return Wrap(
                        spacing: 12.0,
                        runSpacing: 12.0,
                        alignment: WrapAlignment.start,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        direction: Axis.horizontal,
                        runAlignment: WrapAlignment.start,
                        verticalDirection: VerticalDirection.down,
                        clipBehavior: Clip.none,
                        children: List.generate(genralhealthCheckups.length,
                            (genralhealthCheckupsIndex) {
                          final genralhealthCheckupsItem =
                              genralhealthCheckups[genralhealthCheckupsIndex];
                          return wrapWithModel(
                            model: _model.diognosticComModels1.getModel(
                              genralhealthCheckupsIndex.toString(),
                              genralhealthCheckupsIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: DiognosticComWidget(
                              key: Key(
                                'Keytvn_${genralhealthCheckupsIndex.toString()}',
                              ),
                              width: () {
                                if (MediaQuery.sizeOf(context).width < 810.0) {
                                  return ((MediaQuery.sizeOf(context).width -
                                          48) *
                                      1 /
                                      2);
                                } else if ((MediaQuery.sizeOf(context).width >=
                                        810.0) &&
                                    (MediaQuery.sizeOf(context).width <
                                        1280.0)) {
                                  return ((MediaQuery.sizeOf(context).width -
                                          80) *
                                      1 /
                                      4);
                                } else if ((MediaQuery.sizeOf(context).width >=
                                        1280.0) &&
                                    (MediaQuery.sizeOf(context).width <
                                        2560.0)) {
                                  return ((MediaQuery.sizeOf(context).width -
                                          112) *
                                      1 /
                                      6);
                                } else {
                                  return ((MediaQuery.sizeOf(context).width -
                                          112) *
                                      1 /
                                      6);
                                }
                              }(),
                              data: genralhealthCheckupsItem,
                              ontapAdd: () async {
                                context
                                    .pushNamed(DiagnosticCartWidget.routeName);
                              },
                            ),
                          );
                        }),
                      );
                    },
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 16.0),
                  child: wrapWithModel(
                    model: _model.rowComponetModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: RowComponetWidget(
                      text: 'Blood-Related Tests',
                      viewAllText: 'ViewAll',
                      ontap: () async {
                        context.pushNamed(BloodRelatedTestsWidget.routeName);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final bloodRelatedTests = FFAppState()
                          .DiagnosticList
                          .where((e) => e.bloodRelatedTests == true)
                          .toList();

                      return Wrap(
                        spacing: 16.0,
                        runSpacing: 16.0,
                        alignment: WrapAlignment.start,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        direction: Axis.horizontal,
                        runAlignment: WrapAlignment.start,
                        verticalDirection: VerticalDirection.down,
                        clipBehavior: Clip.none,
                        children: List.generate(bloodRelatedTests.length,
                            (bloodRelatedTestsIndex) {
                          final bloodRelatedTestsItem =
                              bloodRelatedTests[bloodRelatedTestsIndex];
                          return Container(
                              width: 100, height: 100, color: Colors.green);
                        }),
                      );
                    },
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 16.0, 20.0, 16.0),
                  child: wrapWithModel(
                    model: _model.rowComponetModel3,
                    updateCallback: () => safeSetState(() {}),
                    child: RowComponetWidget(
                      text: 'Specialized Tests',
                      viewAllText: 'ViewAll',
                      ontap: () async {
                        context.pushNamed(SpecializedTestsWidget.routeName);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final specializedTests = FFAppState()
                          .DiagnosticList
                          .where((e) => e.specializedTests == true)
                          .toList();

                      return Wrap(
                        spacing: 16.0,
                        runSpacing: 16.0,
                        alignment: WrapAlignment.start,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        direction: Axis.horizontal,
                        runAlignment: WrapAlignment.start,
                        verticalDirection: VerticalDirection.down,
                        clipBehavior: Clip.none,
                        children: List.generate(specializedTests.length,
                            (specializedTestsIndex) {
                          final specializedTestsItem =
                              specializedTests[specializedTestsIndex];
                          return wrapWithModel(
                            model: _model.diognosticComModels2.getModel(
                              specializedTestsIndex.toString(),
                              specializedTestsIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: DiognosticComWidget(
                              key: Key(
                                'Keykzh_${specializedTestsIndex.toString()}',
                              ),
                              width: () {
                                if (MediaQuery.sizeOf(context).width < 810.0) {
                                  return ((MediaQuery.sizeOf(context).width -
                                          48) *
                                      1 /
                                      2);
                                } else if ((MediaQuery.sizeOf(context).width >=
                                        810.0) &&
                                    (MediaQuery.sizeOf(context).width <
                                        1280.0)) {
                                  return ((MediaQuery.sizeOf(context).width -
                                          80) *
                                      1 /
                                      4);
                                } else if ((MediaQuery.sizeOf(context).width >=
                                        1280.0) &&
                                    (MediaQuery.sizeOf(context).width <
                                        2560.0)) {
                                  return ((MediaQuery.sizeOf(context).width -
                                          112) *
                                      1 /
                                      6);
                                } else {
                                  return ((MediaQuery.sizeOf(context).width -
                                          112) *
                                      1 /
                                      6);
                                }
                              }(),
                              data: specializedTestsItem,
                              ontapAdd: () async {
                                context
                                    .pushNamed(DiagnosticCartWidget.routeName);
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
    );
  }
}
