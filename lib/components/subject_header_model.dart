import '/components/class_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'subject_header_widget.dart' show SubjectHeaderWidget;
import 'package:flutter/material.dart';

class SubjectHeaderModel extends FlutterFlowModel<SubjectHeaderWidget> {
  ///  Local state fields for this component.

  bool isClassesClosed = true;

  ///  State fields for stateful widgets in this component.

  // Models for ClassItem.
  late FlutterFlowDynamicModels<ClassItemModel> classItemModels;

  @override
  void initState(BuildContext context) {
    classItemModels = FlutterFlowDynamicModels(() => ClassItemModel());
  }

  @override
  void dispose() {
    classItemModels.dispose();
  }
}
