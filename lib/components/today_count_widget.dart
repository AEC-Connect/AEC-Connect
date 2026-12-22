import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'today_count_model.dart';
export 'today_count_model.dart';

/// Live number of check-ins today.
class TodayCountWidget extends StatefulWidget {
  const TodayCountWidget({super.key});

  @override
  State<TodayCountWidget> createState() => _TodayCountWidgetState();
}

class _TodayCountWidgetState extends State<TodayCountWidget> {
  late TodayCountModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TodayCountModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<DropInAnalyticsRecord>>(
      stream: queryDropInAnalyticsRecord(
        queryBuilder: (dropInAnalyticsRecord) => dropInAnalyticsRecord.where(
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
        List<DropInAnalyticsRecord> todayCountQueryDropInAnalyticsRecordList =
            snapshot.data!;

        return Container(
          child: Text(
            'Here now: ${todayCountQueryDropInAnalyticsRecordList.length.toString()}',
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelLarge.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).primaryText,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).labelLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelLarge.fontStyle,
                ),
          ),
        );
      },
    );
  }
}
