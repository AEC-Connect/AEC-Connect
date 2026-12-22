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

/// Returns all course documents that currently have at least one tutor on
/// shift (has_available_tutor == true).
///
/// Runs a single filtered Firestore query, so it only reads available
/// courses. Call once on page load and store the result in a page state;
/// subject cards then filter that list locally instead of querying. No
/// arguments.
Future<List<CoursesRecord>> fetchAvailableCourseDocs() async {
  return await queryCoursesRecordOnce(
    queryBuilder: (q) => q.where('has_available_tutor', isEqualTo: true),
  );
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
