import '/components/course_chip_widget.dart';
import '/components/top_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'tutor_competency_widget.dart' show TutorCompetencyWidget;
import 'package:flutter/material.dart';

class TutorCompetencyModel extends FlutterFlowModel<TutorCompetencyWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TopBar.
  late TopBarModel topBarModel;
  // Models for CourseChip.
  late FlutterFlowDynamicModels<CourseChipModel> courseChipModels;

  @override
  void initState(BuildContext context) {
    topBarModel = createModel(context, () => TopBarModel());
    courseChipModels = FlutterFlowDynamicModels(() => CourseChipModel());
  }

  @override
  void dispose() {
    topBarModel.dispose();
    courseChipModels.dispose();
  }
}
