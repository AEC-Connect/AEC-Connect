// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

Future<void> setOpenStatus(
  BuildContext context,
  String? code,
  bool isSubject,
  bool isOpen,
) async {
  // Captured first: a filtered list can remove the row once it changes.
  final messenger = ScaffoldMessenger.of(context);
  final theme = FlutterFlowTheme.of(context);
  var message = '$code ${isOpen ? 'opened' : 'closed'}';
  var ok = true;
  try {
    final matches = await FirebaseFirestore.instance
        .collection(isSubject ? 'subjects' : 'courses')
        .where(isSubject ? 'abbreviation' : 'course_code', isEqualTo: code)
        .limit(1)
        .get();
    await matches.docs.first.reference.update({
      'is_open': isOpen,
      if (isSubject) 'updated_at': FieldValue.serverTimestamp(),
      if (isSubject) 'updated_by': currentUserReference,
    });
    if (isSubject) await setSubjectCoursesOpen(code!, isOpen);
    // One record per change, so there is a history of who did what.
    await FirebaseFirestore.instance.collection('drop_in_analytics').add({
      'status': isOpen ? 'opened' : 'closed',
      'subject': isSubject ? code : matches.docs.first.data()['subject'],
      if (!isSubject) 'section_id': code,
      'changed_by': currentUserReference,
      'changed_at': FieldValue.serverTimestamp(),
    });
  } catch (e) {
    ok = false;
    message = 'Could not update $code. Please try again.';
  }
  // Floats above the tab bar so it never blocks Classes or Check In.
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(SnackBar(
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.fromLTRB(16, 0, 16, 88),
    duration: const Duration(seconds: 2),
    elevation: 0,
    backgroundColor: ok ? theme.primary : theme.error,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    content: Row(children: [
      Icon(ok ? Icons.check_circle_rounded : Icons.error_rounded,
          color: Colors.white, size: 20),
      const SizedBox(width: 8),
      Expanded(
          child: Text(message,
              style: theme.bodyMedium.copyWith(color: Colors.white))),
    ]),
  ));
}
