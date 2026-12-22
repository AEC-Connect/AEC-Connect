import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/button3_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'close_section_popup_model.dart';
export 'close_section_popup_model.dart';

/// Bottom sheet that confirms closing a subject or class.
class CloseSectionPopupWidget extends StatefulWidget {
  const CloseSectionPopupWidget({
    super.key,
    String? code,
    bool? isSubject,
  })  : this.code = code ?? '',
        this.isSubject = isSubject ?? false;

  final String code;
  final bool isSubject;

  @override
  State<CloseSectionPopupWidget> createState() =>
      _CloseSectionPopupWidgetState();
}

class _CloseSectionPopupWidgetState extends State<CloseSectionPopupWidget> {
  late CloseSectionPopupModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CloseSectionPopupModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
          crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
              crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: FlutterFlowTheme.of(context).error,
                  size: 28.0,
                ),
                Text(
                  'Close ${widget.code}?',
                  style: FlutterFlowTheme.of(context).headlineSmall.override(
                        font: GoogleFonts.inter(
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primaryText,
                        letterSpacing: 0.0,
                        fontWeight: FlutterFlowTheme.of(context)
                            .headlineSmall
                            .fontWeight,
                        fontStyle: FlutterFlowTheme.of(context)
                            .headlineSmall
                            .fontStyle,
                      ),
                ),
              ].divide(SizedBox(width: 12.0)),
            ),
            if (!widget.isSubject)
              StreamBuilder<List<DropInAnalyticsRecord>>(
                stream: queryDropInAnalyticsRecord(
                  queryBuilder: (dropInAnalyticsRecord) => dropInAnalyticsRecord
                      .where(
                        'section_id',
                        isEqualTo: widget.code,
                      )
                      .where(
                        'role',
                        isEqualTo: EnumRole.student.serialize(),
                      )
                      .where(
                        'status',
                        isEqualTo: 'checked_in',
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
                  List<DropInAnalyticsRecord>
                      classStudentsDropInAnalyticsRecordList = snapshot.data!;

                  return Container(
                    child: Text(
                      'Students currently checked in: ${classStudentsDropInAnalyticsRecordList.length.toString()}. Closing ${widget.code} will stop new check-ins immediately.',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  );
                },
              ),
            if (widget.isSubject)
              StreamBuilder<List<DropInAnalyticsRecord>>(
                stream: queryDropInAnalyticsRecord(
                  queryBuilder: (dropInAnalyticsRecord) => dropInAnalyticsRecord
                      .where(
                        'subject',
                        isEqualTo: widget.code,
                      )
                      .where(
                        'role',
                        isEqualTo: EnumRole.student.serialize(),
                      )
                      .where(
                        'status',
                        isEqualTo: 'checked_in',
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
                  List<DropInAnalyticsRecord>
                      subjectStudentsDropInAnalyticsRecordList = snapshot.data!;

                  return Container(
                    child: Text(
                      'Students currently checked in: ${subjectStudentsDropInAnalyticsRecordList.length.toString()}. Closing ${widget.code} will stop new check-ins immediately.',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  );
                },
              ),
            InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                Navigator.pop(context);
                await actions.setOpenStatus(
                  context,
                  widget.code,
                  widget.isSubject,
                  false,
                );
              },
              child: Container(
                child: wrapWithModel(
                  model: _model.button3Model1,
                  updateCallback: () => safeSetState(() {}),
                  child: Button3Widget(
                    iconPresent: false,
                    iconEndPresent: false,
                    content: 'Confirm & Close',
                    variant: 'destructive',
                    size: 'medium',
                    fullWidth: true,
                    loading: false,
                    disabled: false,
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
                Navigator.pop(context);
              },
              child: Container(
                child: wrapWithModel(
                  model: _model.button3Model2,
                  updateCallback: () => safeSetState(() {}),
                  child: Button3Widget(
                    iconPresent: false,
                    iconEndPresent: false,
                    content: 'Keep Open',
                    variant: 'ghost',
                    size: 'medium',
                    fullWidth: true,
                    loading: false,
                    disabled: false,
                  ),
                ),
              ),
            ),
          ].divide(SizedBox(height: 16.0)),
        ),
      ),
    );
  }
}
