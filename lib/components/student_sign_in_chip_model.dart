import '/components/button3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'student_sign_in_chip_widget.dart' show StudentSignInChipWidget;
import 'package:flutter/material.dart';

class StudentSignInChipModel extends FlutterFlowModel<StudentSignInChipWidget> {
  ///  Local state fields for this component.

  String? name = '';

  String? courseCode;

  String? checkInTime;

  ///  State fields for stateful widgets in this component.

  // Model for Button.
  late Button3Model buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => Button3Model());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
