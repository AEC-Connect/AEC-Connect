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

/// Opens or closes every course in a subject.
///
/// Finds all courses whose `subject` matches the given abbreviation
/// (e.g. "MTH") and sets each one's `is_open` field to `isOpen` in a single
/// batched write. Does not toggle: pass true to open all of the subject's
/// courses or false to close them.
Future setSubjectCoursesOpen(
  String subject,
  bool isOpen,
) async {
  final courses = await queryCoursesRecordOnce(
    queryBuilder: (q) =>
        q.where('subject', isEqualTo: subject.trim().toUpperCase()),
  );

  if (courses.isEmpty) return;

  final batch = FirebaseFirestore.instance.batch();
  for (final course in courses) {
    batch.update(course.reference, {'is_open': isOpen});
  }
  await batch.commit();
}
