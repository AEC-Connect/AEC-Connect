import '/components/check_in_success_toast_widget.dart';
import '/components/check_in_tabs_widget.dart';
import '/components/reception_nav_bar_widget.dart';
import '/components/student_sign_in_chip_widget.dart';
import '/components/today_count_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'check_in_widget.dart' show CheckInWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CheckInModel extends FlutterFlowModel<CheckInWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getTutorEmails] action in CheckIn widget.
  List<String>? tutorEmails;
  // Model for TodayCount.
  late TodayCountModel todayCountModel;
  // Model for CheckInTabs.
  late CheckInTabsModel checkInTabsModel;
  // State field(s) for StudentIdSearchField widget.
  FocusNode? studentIdSearchFieldFocusNode;
  TextEditingController? studentIdSearchFieldTextController;
  late MaskTextInputFormatter studentIdSearchFieldMask;
  String? Function(BuildContext, String?)?
      studentIdSearchFieldTextControllerValidator;
  // Stores action output result for [Custom Action - lookupStudentName] action in StudentIdSearchField widget.
  String? foundStudentName;
  // Stores action output result for [Custom Action - lookupTutorByEmail] action in StudentSearchIcon widget.
  String? tappedTutorName;
  // State field(s) for TutorEmailSearchField widget.
  final tutorEmailSearchFieldKey = GlobalKey();
  FocusNode? tutorEmailSearchFieldFocusNode;
  TextEditingController? tutorEmailSearchFieldTextController;
  String? tutorEmailSearchFieldSelectedOption;
  String? Function(BuildContext, String?)?
      tutorEmailSearchFieldTextControllerValidator;
  // Stores action output result for [Custom Action - lookupTutorByEmail] action in TutorEmailSearchField widget.
  String? foundTutorName;
  // Models for StudentSignInChip.
  late FlutterFlowDynamicModels<StudentSignInChipModel> studentSignInChipModels;
  // Models for TutorSignInChip.
  late FlutterFlowDynamicModels<StudentSignInChipModel> tutorSignInChipModels;
  // Model for ReceptionNavBar component.
  late ReceptionNavBarModel receptionNavBarModel;
  // Model for CheckInSuccessToast.
  late CheckInSuccessToastModel checkInSuccessToastModel;

  @override
  void initState(BuildContext context) {
    todayCountModel = createModel(context, () => TodayCountModel());
    checkInTabsModel = createModel(context, () => CheckInTabsModel());
    studentSignInChipModels =
        FlutterFlowDynamicModels(() => StudentSignInChipModel());
    tutorSignInChipModels =
        FlutterFlowDynamicModels(() => StudentSignInChipModel());
    receptionNavBarModel = createModel(context, () => ReceptionNavBarModel());
    checkInSuccessToastModel =
        createModel(context, () => CheckInSuccessToastModel());
  }

  @override
  void dispose() {
    todayCountModel.dispose();
    checkInTabsModel.dispose();
    studentIdSearchFieldFocusNode?.dispose();
    studentIdSearchFieldTextController?.dispose();

    tutorEmailSearchFieldFocusNode?.dispose();

    studentSignInChipModels.dispose();
    tutorSignInChipModels.dispose();
    receptionNavBarModel.dispose();
    checkInSuccessToastModel.dispose();
  }
}
