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

/// Returns every tutor whose availability covers the current time today, with
/// their competencies and the minutes left in their current shift.
///
/// Each item: {"name": String, "competencies": List<String>, "minutesLeft":
/// int}
Future<List<dynamic>> getOnShiftTutors() async {
  const days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  final now = DateTime.now();
  final today = days[now.weekday - 1];
  final nowMinutes = now.hour * 60 + now.minute;

  // "4:00 PM" / "10:30 AM" / "4pm" -> minutes after midnight, or null.
  int? parseMinutes(dynamic value) {
    if (value == null) return null;
    final match = RegExp(r'^\s*(\d{1,2})(?::(\d{2}))?\s*([AaPp])\.?[Mm]\.?\s*$')
        .firstMatch(value.toString());
    if (match == null) return null;
    final hour = int.parse(match.group(1)!);
    final minute = int.tryParse(match.group(2) ?? '0') ?? 0;
    if (hour < 1 || hour > 12 || minute > 59) return null;
    final isPm = match.group(3)!.toLowerCase() == 'p';
    return (hour % 12 + (isPm ? 12 : 0)) * 60 + minute;
  }

  final tutors = await FirebaseFirestore.instance.collection('tutors').get();

  final subjectDocs =
      await FirebaseFirestore.instance.collection('subjects').get();
  final openSubjects = subjectDocs.docs
      .where((d) => d.data()['is_open'] == true)
      .map((d) =>
          (d.data()['abbreviation'] ?? d.id).toString().trim().toUpperCase())
      .toSet();

  final results = await Future.wait(tutors.docs.map((tutor) async {
    final slots = await tutor.reference
        .collection('availability')
        .where('dayOfWeek', isEqualTo: today)
        .get();

    int? minutesLeft;
    final subjects = <String>{};
    for (final slot in slots.docs) {
      final data = slot.data();
      final start = parseMinutes(data['startTime']);
      final end = parseMinutes(data['endTime']);
      if (start == null || end == null) continue;
      if (nowMinutes >= start && nowMinutes < end) {
        final left = end - nowMinutes;
        if (minutesLeft == null || left > minutesLeft) minutesLeft = left;
        final subject = (data['subject'] ?? '').toString().trim().toUpperCase();
        if (subject.isNotEmpty && openSubjects.contains(subject)) {
          subjects.add(subject);
        }
      }
    }
    if (minutesLeft == null || subjects.isEmpty) return null;

    final data = tutor.data();
    final competencies = (data['competencies'] as List? ?? [])
        .map((c) => c.toString().trim())
        .where((c) => c.isNotEmpty)
        .where((c) => subjects.contains(
            (scheduleAbbreviationForCourse(c) ?? c.split(' ').first)
                .toUpperCase()))
        .toList();

    return <String, dynamic>{
      'name': (data['name'] ?? '').toString().trim(),
      'competencies': competencies,
      'minutesLeft': minutesLeft,
    };
  }));

  return results
      .whereType<Map<String, dynamic>>()
      .where((t) => (t['name'] as String).isNotEmpty)
      .toList();
}
