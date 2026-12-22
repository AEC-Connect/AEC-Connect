import '/backend/backend.dart';
import '/components/class_item_widget.dart';
import '/components/close_section_popup_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'subject_header_model.dart';
export 'subject_header_model.dart';

class SubjectHeaderWidget extends StatefulWidget {
  const SubjectHeaderWidget({
    super.key,
    required this.subjectDoc,
    required this.isDisabled,
  });

  final SubjectsRecord? subjectDoc;
  final bool? isDisabled;

  @override
  State<SubjectHeaderWidget> createState() => _SubjectHeaderWidgetState();
}

class _SubjectHeaderWidgetState extends State<SubjectHeaderWidget> {
  late SubjectHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubjectHeaderModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        StreamBuilder<List<SubjectsRecord>>(
          stream: querySubjectsRecord(
            queryBuilder: (subjectsRecord) => subjectsRecord.where(
              'abbreviation',
              isEqualTo: widget.subjectDoc?.abbreviation,
            ),
            singleRecord: true,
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
            List<SubjectsRecord> containerSubjectsRecordList = snapshot.data!;
            // Return an empty Container when the item does not exist.
            if (snapshot.data!.isEmpty) {
              return Container();
            }
            final containerSubjectsRecord =
                containerSubjectsRecordList.isNotEmpty
                    ? containerSubjectsRecordList.first
                    : null;

            return Container(
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.0),
                  topRight: Radius.circular(16.0),
                  bottomLeft: Radius.circular(valueOrDefault<double>(
                    !_model.isClassesClosed ? 0.0 : 16.0,
                    0.0,
                  )),
                  bottomRight: Radius.circular(valueOrDefault<double>(
                    !_model.isClassesClosed ? 0.0 : 16.0,
                    0.0,
                  )),
                ),
                shape: BoxShape.rectangle,
                border: Border.all(
                  color: FlutterFlowTheme.of(context).alternate,
                  width: 1.0,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              if (widget.isDisabled!) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'No Tutors available for Subject',
                                      style: TextStyle(
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).secondary,
                                  ),
                                );
                              } else {
                                _model.isClassesClosed =
                                    !_model.isClassesClosed;
                                safeSetState(() {});
                              }
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 24.0,
                                  height: 24.0,
                                  child: Stack(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    children: [
                                      if (widget.isDisabled ?? true)
                                        Icon(
                                          Icons.not_interested,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 24.0,
                                        ),
                                      if (valueOrDefault<bool>(
                                        _model.isClassesClosed ? false : true,
                                        true,
                                      ))
                                        Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          size: 24.0,
                                        ),
                                      if (valueOrDefault<bool>(
                                        _model.isClassesClosed &&
                                                !widget.isDisabled!
                                            ? true
                                            : false,
                                        true,
                                      ))
                                        Icon(
                                          Icons.keyboard_arrow_right_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          size: 24.0,
                                        ),
                                    ],
                                  ),
                                ),
                                Text(
                                  valueOrDefault<String>(
                                    widget.subjectDoc?.abbreviation,
                                    'ABC',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ].divide(SizedBox(width: 8.0)),
                            ),
                          ),
                          Builder(
                            builder: (context) {
                              if (containerSubjectsRecord?.isOpen ?? false) {
                                return FlutterFlowIconButton(
                                  borderRadius: 0.0,
                                  icon: Icon(
                                    Icons.toggle_on_rounded,
                                    color: FlutterFlowTheme.of(context).success,
                                    size: 60.0,
                                  ),
                                  onPressed: () async {
                                    await showModalBottomSheet(
                                      isScrollControlled: true,
                                      context: context,
                                      builder: (context) {
                                        return Padding(
                                          padding:
                                              MediaQuery.viewInsetsOf(context),
                                          child: CloseSectionPopupWidget(
                                            code: widget
                                                .subjectDoc?.abbreviation,
                                            isSubject: true,
                                          ),
                                        );
                                      },
                                    ).then((value) => safeSetState(() {}));
                                  },
                                );
                              } else {
                                return FlutterFlowIconButton(
                                  borderRadius: 0.0,
                                  icon: Icon(
                                    Icons.toggle_off_sharp,
                                    color: FlutterFlowTheme.of(context).error,
                                    size: 60.0,
                                  ),
                                  onPressed: () async {
                                    await actions.setOpenStatus(
                                      context,
                                      widget.subjectDoc?.abbreviation,
                                      true,
                                      true,
                                    );
                                  },
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ].divide(SizedBox(height: 16.0)),
                  ),
                ),
              ),
            );
          },
        ),
        Container(
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).accent3,
          ),
          child: Visibility(
            visible: !_model.isClassesClosed,
            child: StreamBuilder<List<CoursesRecord>>(
              stream: queryCoursesRecord(
                queryBuilder: (coursesRecord) => coursesRecord
                    .where(
                      'subject',
                      isEqualTo: widget.subjectDoc?.abbreviation,
                    )
                    .where(
                      'has_available_tutor',
                      isEqualTo: true,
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
                List<CoursesRecord> listViewCoursesRecordList = snapshot.data!;

                return ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: listViewCoursesRecordList.length,
                  itemBuilder: (context, listViewIndex) {
                    final listViewCoursesRecord =
                        listViewCoursesRecordList[listViewIndex];
                    return wrapWithModel(
                      model: _model.classItemModels.getModel(
                        listViewCoursesRecord.courseCode,
                        listViewIndex,
                      ),
                      updateCallback: () => safeSetState(() {}),
                      child: ClassItemWidget(
                        key: Key(
                          'Key99e_${listViewCoursesRecord.courseCode}',
                        ),
                        courseDoc: listViewCoursesRecord,
                        isSubjectClosed: !widget.subjectDoc!.isOpen,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
