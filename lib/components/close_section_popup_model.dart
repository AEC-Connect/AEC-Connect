import '/components/button3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'close_section_popup_widget.dart' show CloseSectionPopupWidget;
import 'package:flutter/material.dart';

class CloseSectionPopupModel extends FlutterFlowModel<CloseSectionPopupWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Button3.
  late Button3Model button3Model1;
  // Model for Button3.
  late Button3Model button3Model2;

  @override
  void initState(BuildContext context) {
    button3Model1 = createModel(context, () => Button3Model());
    button3Model2 = createModel(context, () => Button3Model());
  }

  @override
  void dispose() {
    button3Model1.dispose();
    button3Model2.dispose();
  }
}
