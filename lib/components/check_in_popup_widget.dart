import '/components/button3_widget.dart';
import '/components/class_picker_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'check_in_popup_model.dart';
export 'check_in_popup_model.dart';

/// Bottom sheet that checks in the student or tutor just found.
class CheckInPopupWidget extends StatefulWidget {
  const CheckInPopupWidget({super.key});

  @override
  State<CheckInPopupWidget> createState() => _CheckInPopupWidgetState();
}

class _CheckInPopupWidgetState extends State<CheckInPopupWidget> {
  late CheckInPopupModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CheckInPopupModel());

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
            Text(
              FFAppState().sSelName,
              style: FlutterFlowTheme.of(context).headlineSmall.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).primary,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                  ),
            ),
            Text(
              ((String? id, String? role) {
                return role == 'tutor'
                    ? '$id · Tutor Shift'
                    : 'ID $id · Student Drop-In';
              }(FFAppState().sSelId, FFAppState().sSelRole)),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).secondaryText,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
            wrapWithModel(
              model: _model.classPickerModel,
              updateCallback: () => safeSetState(() {}),
              child: ClassPickerWidget(),
            ),
            if (((String? error, String? picked) {
                  return error != '' &&
                      !(error!.startsWith('Choose') && picked != '');
                }(_model.error, FFAppState().sSelClass)) ??
                true)
              Text(
                _model.error!,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).error,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
            InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                _model.checkInError = await actions.checkInParticipant(
                  FFAppState().sSelId,
                  FFAppState().sSelName,
                  FFAppState().sSelClass,
                  FFAppState().sSelRole,
                );
                if (_model.checkInError == '') {
                  FFAppState().sShowToast = true;
                  FFAppState().update(() {});
                  Navigator.pop(context);
                  await Future.delayed(
                    Duration(
                      milliseconds: 2500,
                    ),
                  );
                  FFAppState().sShowToast = false;
                  FFAppState().update(() {});
                } else {
                  _model.error = _model.checkInError;
                  safeSetState(() {});
                }

                safeSetState(() {});
              },
              child: Container(
                child: wrapWithModel(
                  model: _model.button3Model1,
                  updateCallback: () => safeSetState(() {}),
                  child: Button3Widget(
                    iconPresent: false,
                    iconEndPresent: false,
                    content: 'Check In',
                    variant: 'primary',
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
                    content: 'Cancel',
                    variant: 'outline',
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
