import '/backend/backend.dart';
import '/components/check_in_choice_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'class_picker_model.dart';
export 'class_picker_model.dart';

/// Picks the subject, and for students the class, to check into.
class ClassPickerWidget extends StatefulWidget {
  const ClassPickerWidget({super.key});

  @override
  State<ClassPickerWidget> createState() => _ClassPickerWidgetState();
}

class _ClassPickerWidgetState extends State<ClassPickerWidget> {
  late ClassPickerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ClassPickerModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
      crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          'Subject',
          style: FlutterFlowTheme.of(context).labelMedium.override(
                font: GoogleFonts.inter(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).primary,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
              ),
        ),
        Container(
          height: 44.0,
          child: StreamBuilder<List<SubjectsRecord>>(
            stream: querySubjectsRecord(
              queryBuilder: (subjectsRecord) =>
                  subjectsRecord.orderBy('abbreviation'),
            ),
            builder: (context, snapshot) {
              // Customize what your widget looks like when it's loading.
              if (!snapshot.hasData) {
                return Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                );
              }
              List<SubjectsRecord> subjectListSubjectsRecordList =
                  snapshot.data!;

              return Builder(
                builder: (context) {
                  final listItem = subjectListSubjectsRecordList.toList();

                  return ListView.separated(
                    padding: EdgeInsets.zero,
                    primary: false,
                    scrollDirection: Axis.horizontal,
                    itemCount: listItem.length,
                    separatorBuilder: (_, __) => SizedBox(width: 8.0),
                    itemBuilder: (context, listItemIndex) {
                      final listItemItem = listItem[listItemIndex];
                      return InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          if (listItemItem.isOpen) {
                            _model.subject = listItemItem.abbreviation;
                            safeSetState(() {});
                            _model.noTutor = false;
                            safeSetState(() {});
                            if (FFAppState().sSelRole == 'tutor') {
                              FFAppState().sSelClass =
                                  listItemItem.abbreviation;
                              FFAppState().update(() {});
                            } else {
                              FFAppState().sSelClass = '';
                              FFAppState().update(() {});
                            }
                          }
                        },
                        child: Container(
                          width: 125.0,
                          child: wrapWithModel(
                            model: _model.subjectChoiceModels.getModel(
                              listItemIndex.toString(),
                              listItemIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: CheckInChoiceWidget(
                              key: Key(
                                'Key56u_${listItemIndex.toString()}',
                              ),
                              isOpen: listItemItem.isOpen,
                              label: listItemItem.abbreviation,
                              selected:
                                  _model.subject == listItemItem.abbreviation,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
        if (((String? role, String? subject) {
              return role != 'tutor' && subject != '';
            }(FFAppState().sSelRole, _model.subject)) ??
            true)
          Text(
            'Class',
            style: FlutterFlowTheme.of(context).labelMedium.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelMedium.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).primary,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).labelMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                ),
          ),
        if (((String? role, String? subject) {
              return role != 'tutor' && subject != '';
            }(FFAppState().sSelRole, _model.subject)) ??
            true)
          Container(
            height: 260.0,
            child: StreamBuilder<List<CoursesRecord>>(
              stream: queryCoursesRecord(
                queryBuilder: (coursesRecord) => coursesRecord.where(
                  'subject',
                  isEqualTo: _model.subject,
                ),
              ),
              builder: (context, snapshot) {
                // Customize what your widget looks like when it's loading.
                if (!snapshot.hasData) {
                  return Center(
                    child: SizedBox(
                      width: 50.0,
                      height: 50.0,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                  );
                }
                List<CoursesRecord> classListCoursesRecordList = snapshot.data!;

                return Builder(
                  builder: (context) {
                    final listItem = classListCoursesRecordList.toList();

                    return ListView.separated(
                      padding: EdgeInsets.zero,
                      primary: false,
                      scrollDirection: Axis.vertical,
                      itemCount: listItem.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.0),
                      itemBuilder: (context, listItemIndex) {
                        final listItemItem = listItem[listItemIndex];
                        return InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            if (listItemItem.isOpen) {
                              FFAppState().sSelClass = listItemItem.courseCode;
                              FFAppState().update(() {});
                              _model.hasTutor = await actions.courseHasTutor(
                                listItemItem.courseCode,
                              );
                              _model.noTutor = !_model.hasTutor!;
                              safeSetState(() {});
                            }

                            safeSetState(() {});
                          },
                          child: Container(
                            child: wrapWithModel(
                              model: _model.classChoiceModels.getModel(
                                listItemIndex.toString(),
                                listItemIndex,
                              ),
                              updateCallback: () => safeSetState(() {}),
                              child: CheckInChoiceWidget(
                                key: Key(
                                  'Keyi2p_${listItemIndex.toString()}',
                                ),
                                isOpen: listItemItem.isOpen,
                                label:
                                    '${listItemItem.courseCode} – ${listItemItem.courseName}',
                                selected: FFAppState().sSelClass ==
                                    listItemItem.courseCode,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        if (_model.noTutor ?? true)
          Text(
            'No tutor on shift for this class. You can still check in.',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).warning,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
      ].divide(SizedBox(height: 12.0)),
    );
  }
}
