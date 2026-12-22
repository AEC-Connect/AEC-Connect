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

/// True when a tutor competent in [courseCode] is scheduled right now or was
/// checked in by reception today.
Future<bool> courseHasTutor(String courseCode) async {
  final db = FirebaseFirestore.instance;
  final checkedIn = await db
      .collection('drop_in_analytics')
      .where('role', isEqualTo: 'tutor')
      .where('status', isEqualTo: 'checked_in')
      .get();
  final now = DateTime.now();
  final midnight = DateTime(now.year, now.month, now.day);
  for (final doc in checkedIn.docs) {
    final data = doc.data();
    final time = (data['checked_in_time'] as Timestamp?)?.toDate();
    if (time != null &&
        time.isAfter(midnight) &&
        (data['competencies'] as List? ?? []).contains(courseCode)) {
      return true;
    }
  }

  final tutors = await db
      .collection('tutors')
      .where('competencies', arrayContains: courseCode)
      .get();
  final subject =
      scheduleAbbreviationForCourse(courseCode) ?? courseCode.split(' ').first;
  final working = await Future.wait(tutors.docs.map((tutor) async {
    final slots = await tutor.reference.collection('availability').get();
    return isTutorWorking(slots.docs.map((d) => d.data()).toList(), subject) ==
        true;
  }));
  return working.contains(true);
}
