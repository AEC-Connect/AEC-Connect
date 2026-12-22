import '/components/check_in_choice_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'class_picker_widget.dart' show ClassPickerWidget;
import 'package:flutter/material.dart';

class ClassPickerModel extends FlutterFlowModel<ClassPickerWidget> {
  ///  Local state fields for this component.

  String? subject = '';

  bool? noTutor = false;

  ///  State fields for stateful widgets in this component.

  // Models for SubjectChoice.
  late FlutterFlowDynamicModels<CheckInChoiceModel> subjectChoiceModels;
  // Stores action output result for [Custom Action - courseHasTutor] action in ClassRow widget.
  bool? hasTutor;
  // Models for ClassChoice.
  late FlutterFlowDynamicModels<CheckInChoiceModel> classChoiceModels;

  @override
  void initState(BuildContext context) {
    subjectChoiceModels = FlutterFlowDynamicModels(() => CheckInChoiceModel());
    classChoiceModels = FlutterFlowDynamicModels(() => CheckInChoiceModel());
  }

  @override
  void dispose() {
    subjectChoiceModels.dispose();
    classChoiceModels.dispose();
  }
}
