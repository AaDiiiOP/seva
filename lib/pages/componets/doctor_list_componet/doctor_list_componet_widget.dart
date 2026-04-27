import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/main_componets/main_componets_widget.dart';
import '/pages/componets/row_componet/row_componet_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'doctor_list_componet_model.dart';
export 'doctor_list_componet_model.dart';

class DoctorListComponetWidget extends StatefulWidget {
  const DoctorListComponetWidget({super.key});

  @override
  State<DoctorListComponetWidget> createState() =>
      _DoctorListComponetWidgetState();
}

class _DoctorListComponetWidgetState extends State<DoctorListComponetWidget> {
  late DoctorListComponetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DoctorListComponetModel());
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
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 16.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    FFAppState().HomePageIndex = 0;
                    FFAppState().update(() {});

                    context.goNamed(HomeMainPageWidget.routeName);
                  },
                  child: Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(
                      color: Color(0xFFF7FBFE),
                      shape: BoxShape.circle,
                    ),
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(0.0),
                      child: Image.asset(
                        'assets/images/Left_Arrow.png',
                        width: 20.0,
                        height: 20.0,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                Text(
                  'Doctor List',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).neuralmidlight,
                        fontSize: 20.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ]
                  .divide(SizedBox(width: 12.0))
                  .addToStart(SizedBox(width: 20.0))
                  .addToEnd(SizedBox(width: 20.0)),
            ),
          ),
          Container(
            width: double.infinity,
            height: 1.0,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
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
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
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
              ]
                  .divide(SizedBox(width: 12.0))
                  .addToStart(SizedBox(width: 20.0))
                  .addToEnd(SizedBox(width: 20.0)),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                0,
                16.0,
                0,
                0,
              ),
              scrollDirection: Axis.vertical,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                  child: wrapWithModel(
                    model: _model.rowComponetModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: RowComponetWidget(
                      text: 'Explore Doctors Near You',
                      viewAllText: 'View All',
                      ontap: () async {
                        context.pushNamed(ExploreDoctorsWidget.routeName);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final exploreList =
                          FFAppState().ExploreDoctorsNearYou.toList();

                      return Wrap(
                        spacing: 0.0,
                        runSpacing: 16.0,
                        alignment: WrapAlignment.start,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        direction: Axis.horizontal,
                        runAlignment: WrapAlignment.start,
                        verticalDirection: VerticalDirection.down,
                        clipBehavior: Clip.none,
                        children: List.generate(exploreList.length,
                            (exploreListIndex) {
                          final exploreListItem = exploreList[exploreListIndex];
                          return Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 0.0, 8.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  EploreallWidget.routeName,
                                  queryParameters: {
                                    'title': serializeParam(
                                      exploreListItem.name,
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                              child: Container(
                                width: valueOrDefault<double>(
                                  () {
                                    if (MediaQuery.sizeOf(context).width <
                                        810.0) {
                                      return ((MediaQuery.sizeOf(context)
                                                  .width -
                                              72) *
                                          1 /
                                          3);
                                    } else if ((MediaQuery.sizeOf(context)
                                                .width >=
                                            810.0) &&
                                        (MediaQuery.sizeOf(context).width <
                                            1280.0)) {
                                      return ((MediaQuery.sizeOf(context)
                                                  .width -
                                              120) *
                                          1 /
                                          6);
                                    } else if ((MediaQuery.sizeOf(context)
                                                .width >=
                                            1280.0) &&
                                        (MediaQuery.sizeOf(context).width <
                                            2560.0)) {
                                      return ((MediaQuery.sizeOf(context)
                                                  .width -
                                              168) *
                                          1 /
                                          9);
                                    } else {
                                      return ((MediaQuery.sizeOf(context)
                                                  .width -
                                              168) *
                                          1 /
                                          9);
                                    }
                                  }(),
                                  125.0,
                                ),
                                height: 104.0,
                                decoration: BoxDecoration(
                                  color:
                                      FlutterFlowTheme.of(context).ghostWhite,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: CachedNetworkImage(
                                        fadeInDuration:
                                            Duration(milliseconds: 200),
                                        fadeOutDuration:
                                            Duration(milliseconds: 200),
                                        imageUrl: exploreListItem.image,
                                        width: 32.0,
                                        height: 32.0,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Text(
                                      valueOrDefault<String>(
                                        exploreListItem.name,
                                        'Physician',
                                      ),
                                      textAlign: TextAlign.center,
                                      maxLines: 1,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ].divide(SizedBox(height: 8.0)),
                                ),
                              ),
                            ),
                          );
                        }),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(16.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.asset(
                      'assets/images/Bnr-1.png',
                      width: double.infinity,
                      height: 110.0,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                  child: wrapWithModel(
                    model: _model.rowComponetModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: RowComponetWidget(
                      text: 'Available Doctor ',
                      viewAllText: 'View All',
                      ontap: () async {
                        context.pushNamed(AvailableDoctorWidget.routeName);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final doctor = FFAppState().DoctorList.toList();

                      return Wrap(
                        spacing: 16.0,
                        runSpacing: 16.0,
                        alignment: WrapAlignment.start,
                        crossAxisAlignment: WrapCrossAlignment.start,
                        direction: Axis.horizontal,
                        runAlignment: WrapAlignment.start,
                        verticalDirection: VerticalDirection.down,
                        clipBehavior: Clip.none,
                        children: List.generate(doctor.length, (doctorIndex) {
                          final doctorItem = doctor[doctorIndex];
                          return wrapWithModel(
                            model: _model.mainComponetsModels.getModel(
                              doctorIndex.toString(),
                              doctorIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: MainComponetsWidget(
                              key: Key(
                                'Keyzsu_${doctorIndex.toString()}',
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
                              drListData: doctorItem,
                              ontapBook: () async {
                                context
                                    .pushNamed(DoctorProfileWidget.routeName);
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
