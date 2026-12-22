import '/flutter_flow/flutter_flow_util.dart';
import 'course_page_widget.dart' show CoursePageWidget;
import 'package:flutter/material.dart';

class CoursePageModel extends FlutterFlowModel<CoursePageWidget> {
  ///  Local state fields for this page.
  /// Related-tutor search state: idle, loading, found, none or unavailable
  String matchStatus = 'idle';

  /// Every tutor on shift right now, with competencies and minutes left
  List<dynamic> onShiftTutors = [];
  void addToOnShiftTutors(dynamic item) => onShiftTutors.add(item);
  void removeFromOnShiftTutors(dynamic item) => onShiftTutors.remove(item);
  void removeAtIndexFromOnShiftTutors(int index) =>
      onShiftTutors.removeAt(index);
  void insertAtIndexInOnShiftTutors(int index, dynamic item) =>
      onShiftTutors.insert(index, item);
  void updateOnShiftTutorsAtIndex(int index, Function(dynamic) updateFn) =>
      onShiftTutors[index] = updateFn(onShiftTutors[index]);

  /// Related-experience tutors returned for this course
  List<dynamic> suggestions = [];
  void addToSuggestions(dynamic item) => suggestions.add(item);
  void removeFromSuggestions(dynamic item) => suggestions.remove(item);
  void removeAtIndexFromSuggestions(int index) => suggestions.removeAt(index);
  void insertAtIndexInSuggestions(int index, dynamic item) =>
      suggestions.insert(index, item);
  void updateSuggestionsAtIndex(int index, Function(dynamic) updateFn) =>
      suggestions[index] = updateFn(suggestions[index]);

  List<String> directTutors = [];
  void addToDirectTutors(String item) => directTutors.add(item);
  void removeFromDirectTutors(String item) => directTutors.remove(item);
  void removeAtIndexFromDirectTutors(int index) => directTutors.removeAt(index);
  void insertAtIndexInDirectTutors(int index, String item) =>
      directTutors.insert(index, item);
  void updateDirectTutorsAtIndex(int index, Function(String) updateFn) =>
      directTutors[index] = updateFn(directTutors[index]);

  bool noDirectTutor = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getWorkingTutors] action in CoursePage widget.
  List<String>? directTutorResult;
  // Stores action output result for [Custom Action - getOnShiftTutors] action in CoursePage widget.
  List<dynamic>? onShiftResult;
  // Stores action output result for [Custom Action - findRelatedTutors] action in Button widget.
  List<dynamic>? relatedTutorResults;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
