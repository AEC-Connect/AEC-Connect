import '/components/button3_widget.dart';
import '/components/class_picker_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'check_in_popup_widget.dart' show CheckInPopupWidget;
import 'package:flutter/material.dart';

class CheckInPopupModel extends FlutterFlowModel<CheckInPopupWidget> {
  ///  Local state fields for this component.

  String? error = '';

  ///  State fields for stateful widgets in this component.

  // Model for ClassPicker.
  late ClassPickerModel classPickerModel;
  // Stores action output result for [Custom Action - checkInParticipant] action in CheckInButton widget.
  String? checkInError;
  // Model for Button3.
  late Button3Model button3Model1;
  // Model for Button3.
  late Button3Model button3Model2;

  @override
  void initState(BuildContext context) {
    classPickerModel = createModel(context, () => ClassPickerModel());
    button3Model1 = createModel(context, () => Button3Model());
    button3Model2 = createModel(context, () => Button3Model());
  }

  @override
  void dispose() {
    classPickerModel.dispose();
    button3Model1.dispose();
    button3Model2.dispose();
  }
}
