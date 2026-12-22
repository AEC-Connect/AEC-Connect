import '/components/reception_nav_bar_widget.dart';
import '/components/subject_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'close_open_classes_widget.dart' show CloseOpenClassesWidget;
import 'package:flutter/material.dart';

class CloseOpenClassesModel extends FlutterFlowModel<CloseOpenClassesWidget> {
  ///  Local state fields for this page.

  List<String> subjects = [
    'MTH',
    'CHM',
    'BUS',
    'BIO',
    'NUR',
    'CSC',
    'PHY',
    'EGR',
    'ECN',
    'STA'
  ];
  void addToSubjects(String item) => subjects.add(item);
  void removeFromSubjects(String item) => subjects.remove(item);
  void removeAtIndexFromSubjects(int index) => subjects.removeAt(index);
  void insertAtIndexInSubjects(int index, String item) =>
      subjects.insert(index, item);
  void updateSubjectsAtIndex(int index, Function(String) updateFn) =>
      subjects[index] = updateFn(subjects[index]);

  List<String> filters = ['All', 'Open', 'Closed'];
  void addToFilters(String item) => filters.add(item);
  void removeFromFilters(String item) => filters.remove(item);
  void removeAtIndexFromFilters(int index) => filters.removeAt(index);
  void insertAtIndexInFilters(int index, String item) =>
      filters.insert(index, item);
  void updateFiltersAtIndex(int index, Function(String) updateFn) =>
      filters[index] = updateFn(filters[index]);

  String currentFilter = 'All';

  ///  State fields for stateful widgets in this page.

  // Models for SubjectHeader.
  late FlutterFlowDynamicModels<SubjectHeaderModel> subjectHeaderModels;
  // Model for ReceptionNavBar component.
  late ReceptionNavBarModel receptionNavBarModel;

  @override
  void initState(BuildContext context) {
    subjectHeaderModels = FlutterFlowDynamicModels(() => SubjectHeaderModel());
    receptionNavBarModel = createModel(context, () => ReceptionNavBarModel());
  }

  @override
  void dispose() {
    subjectHeaderModels.dispose();
    receptionNavBarModel.dispose();
  }
}
