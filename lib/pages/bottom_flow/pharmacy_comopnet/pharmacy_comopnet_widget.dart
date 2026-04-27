import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/p_componet/p_componet_widget.dart';
import '/pages/componets/row_componet/row_componet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pharmacy_comopnet_model.dart';
export 'pharmacy_comopnet_model.dart';

class PharmacyComopnetWidget extends StatefulWidget {
  const PharmacyComopnetWidget({super.key});

  @override
  State<PharmacyComopnetWidget> createState() => _PharmacyComopnetWidgetState();
}

class _PharmacyComopnetWidgetState extends State<PharmacyComopnetWidget> {
  late PharmacyComopnetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PharmacyComopnetModel());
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
              children: [
                Expanded(
                  child: Text(
                    'Pharmacy',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          fontSize: 20.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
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
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    context.pushNamed(NotificationWidget.routeName);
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
                        'assets/images/Notification.png',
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
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 4.0),
            child: Builder(
              builder: (context) {
                final pharmacylist = _model.pharmacyList.toList();

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children:
                        List.generate(pharmacylist.length, (pharmacylistIndex) {
                      final pharmacylistItem = pharmacylist[pharmacylistIndex];
                      return InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.selectP = pharmacylistIndex;
                          safeSetState(() {});
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _model.selectP == pharmacylistIndex
                                ? FlutterFlowTheme.of(context).greenYellowLight
                                : FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                            borderRadius: BorderRadius.circular(100.0),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).neturalLight,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 12.0, 24.0, 12.0),
                            child: Text(
                              pharmacylistItem,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .neuralmidlight,
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                      );
                    })
                            .divide(SizedBox(width: 16.0))
                            .addToStart(SizedBox(width: 20.0))
                            .addToEnd(SizedBox(width: 20.0)),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                0,
                10.0,
                0,
                0,
              ),
              scrollDirection: Axis.vertical,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 16.0),
                  child: wrapWithModel(
                    model: _model.rowComponetModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: RowComponetWidget(
                      text: 'Top Picks',
                      viewAllText: 'View All',
                      ontap: () async {
                        context.pushNamed(TopPicksWidget.routeName);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final oralBodyCare = FFAppState()
                          .PharmacyList
                          .where((e) => e.oralBodyCare == true)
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
                        children: List.generate(oralBodyCare.length,
                            (oralBodyCareIndex) {
                          final oralBodyCareItem =
                              oralBodyCare[oralBodyCareIndex];
                          return InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              context.pushNamed(
                                PharmacyDetailPageWidget.routeName,
                                queryParameters: {
                                  'img': serializeParam(
                                    oralBodyCareItem.image,
                                    ParamType.String,
                                  ),
                                }.withoutNulls,
                              );
                            },
                            child: wrapWithModel(
                              model: _model.pComponetModels1.getModel(
                                oralBodyCareIndex.toString(),
                                oralBodyCareIndex,
                              ),
                              updateCallback: () => safeSetState(() {}),
                              child: PComponetWidget(
                                key: Key(
                                  'Keye80_${oralBodyCareIndex.toString()}',
                                ),
                                width: () {
                                  if (MediaQuery.sizeOf(context).width <
                                      810.0) {
                                    return ((MediaQuery.sizeOf(context).width -
                                            48) *
                                        1 /
                                        2);
                                  } else if ((MediaQuery.sizeOf(context)
                                              .width >=
                                          810.0) &&
                                      (MediaQuery.sizeOf(context).width <
                                          1280.0)) {
                                    return ((MediaQuery.sizeOf(context).width -
                                            80) *
                                        1 /
                                        4);
                                  } else if ((MediaQuery.sizeOf(context)
                                              .width >=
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
                                pharmacyData: oralBodyCareItem,
                                ontapCart: () async {},
                              ),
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
                      text: 'Baby Products',
                      viewAllText: 'View All',
                      ontap: () async {
                        context.pushNamed(BabyProductsWidget.routeName);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final babyProducts = FFAppState()
                          .PharmacyList
                          .where((e) => e.babyProducts == true)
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
                        children: List.generate(babyProducts.length,
                            (babyProductsIndex) {
                          final babyProductsItem =
                              babyProducts[babyProductsIndex];
                          return wrapWithModel(
                            model: _model.pComponetModels2.getModel(
                              babyProductsIndex.toString(),
                              babyProductsIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: PComponetWidget(
                              key: Key(
                                'Keyrn6_${babyProductsIndex.toString()}',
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
                              pharmacyData: babyProductsItem,
                              ontapCart: () async {
                                context.pushNamed(
                                  PharmacyDetailPageWidget.routeName,
                                  queryParameters: {
                                    'img': serializeParam(
                                      babyProductsItem.image,
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                );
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
                    model: _model.rowComponetModel3,
                    updateCallback: () => safeSetState(() {}),
                    child: RowComponetWidget(
                      text: 'Oral & Body Care',
                      viewAllText: 'View All',
                      ontap: () async {
                        context.pushNamed(OralBodyCareWidget.routeName);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final topPicks = FFAppState()
                          .PharmacyList
                          .where((e) => e.topPickes == true)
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
                        children:
                            List.generate(topPicks.length, (topPicksIndex) {
                          final topPicksItem = topPicks[topPicksIndex];
                          return wrapWithModel(
                            model: _model.pComponetModels3.getModel(
                              topPicksIndex.toString(),
                              topPicksIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: PComponetWidget(
                              key: Key(
                                'Keycxc_${topPicksIndex.toString()}',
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
                              pharmacyData: topPicksItem,
                              ontapCart: () async {
                                context.pushNamed(
                                  PharmacyDetailPageWidget.routeName,
                                  queryParameters: {
                                    'img': serializeParam(
                                      topPicksItem.image,
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                );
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
