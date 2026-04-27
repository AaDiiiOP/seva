import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/componets/appbar/appbar_widget.dart';
import '/pages/componets/main_componets/main_componets_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'available_doctor_model.dart';
export 'available_doctor_model.dart';

class AvailableDoctorWidget extends StatefulWidget {
  const AvailableDoctorWidget({super.key});

  static String routeName = 'AvailableDoctor';
  static String routePath = '/availableDoctor';

  @override
  State<AvailableDoctorWidget> createState() => _AvailableDoctorWidgetState();
}

class _AvailableDoctorWidgetState extends State<AvailableDoctorWidget> {
  late AvailableDoctorModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AvailableDoctorModel());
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
                  title: 'Available Doctor ',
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
                            children:
                                List.generate(doctor.length, (doctorIndex) {
                              final doctorItem = doctor[doctorIndex];
                              return wrapWithModel(
                                model: _model.mainComponetsModels.getModel(
                                  doctorIndex.toString(),
                                  doctorIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: MainComponetsWidget(
                                  key: Key(
                                    'Key4sa_${doctorIndex.toString()}',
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
                                  drListData: doctorItem,
                                  ontapBook: () async {
                                    context.pushNamed(
                                        DoctorProfileWidget.routeName);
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
