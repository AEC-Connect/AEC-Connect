import '/flutter_flow/flutter_flow_util.dart';
import 'course_card_widget.dart' show CourseCardWidget;
import 'package:flutter/material.dart';

class CourseCardModel extends FlutterFlowModel<CourseCardWidget> {
  ///  Local state fields for this component.

  String? classDescription;

  bool availabilityChecked = false;

  bool isLoaded = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - getNextAvailability] action in CourseCard widget.
  String? nextAvailable;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
