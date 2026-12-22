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

// Every course card asks for its next time at once, so the tutors and their
// availability are fetched one time and shared for a few minutes.
Future<List<Map<String, dynamic>>>? _tutorSlotsCache;
DateTime? _tutorSlotsFetchedAt;

Future<List<Map<String, dynamic>>> _loadTutorSlots() async {
  final tutors = await FirebaseFirestore.instance.collection('tutors').get();
  // Fetch every tutor's availability in parallel, not one after another.
  return Future.wait(tutors.docs.map((tutor) async {
    final slots = await tutor.reference.collection('availability').get();
    return <String, dynamic>{
      'competencies': List<String>.from(
          (tutor.data()['competencies'] as List?) ?? const []),
      'slots': slots.docs.map((s) => s.data()).toList(),
    };
  }));
}

Future<String> getNextAvailability(String courseCode) async {
  if (courseCode.trim().isEmpty) {
    return 'Not scheduled';
  }

  const days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  // Convert a time such as "4:30 PM" into minutes after midnight.
  int? parseMinutes(dynamic value) {
    if (value == null) return null;

    final match = RegExp(
      r'^\s*(\d{1,2})(?::(\d{2}))?\s*([AaPp])\.?[Mm]\.?\s*$',
    ).firstMatch(value.toString());

    if (match == null) return null;

    final hour = int.parse(match.group(1)!);
    final minute = int.tryParse(match.group(2) ?? '0') ?? 0;

    if (hour < 1 || hour > 12 || minute > 59) return null;

    final isPm = match.group(3)!.toLowerCase() == 'p';

    return (hour % 12 + (isPm ? 12 : 0)) * 60 + minute;
  }

  // Format minutes after midnight into a readable time.
  String formatTime(int minutes) {
    final hour24 = minutes ~/ 60;
    final minute = minutes % 60;

    final isPm = hour24 >= 12;
    var hour12 = hour24 % 12;

    if (hour12 == 0) hour12 = 12;

    return '$hour12:${minute.toString().padLeft(2, '0')} '
        '${isPm ? 'PM' : 'AM'}';
  }

  try {
    final now = DateTime.now();
    if (_tutorSlotsCache == null ||
        _tutorSlotsFetchedAt == null ||
        now.difference(_tutorSlotsFetchedAt!).inMinutes >= 5) {
      _tutorSlotsFetchedAt = now;
      _tutorSlotsCache = _loadTutorSlots();
    }
    final List<Map<String, dynamic>> tutors;
    try {
      tutors = await _tutorSlotsCache!;
    } catch (e) {
      _tutorSlotsCache = null; // Try again on the next card.
      rethrow;
    }

    // Store availability times by day of the week.
    final shifts = List.generate(7, (_) => <int>[]);

    // Only tutors qualified to teach this course.
    for (final tutor in tutors) {
      if (!(tutor['competencies'] as List<String>).contains(courseCode.trim()))
        continue;

      for (final data in tutor['slots'] as List) {
        final dayText = data['dayOfWeek']?.toString().trim().toLowerCase();

        final dayIndex = days.indexWhere(
          (day) => day.toLowerCase() == dayText,
        );

        if (dayIndex < 0) continue;

        final start = parseMinutes(data['startTime']);

        if (start == null) continue;

        shifts[dayIndex].add(start);
      }
    }

    if (shifts.every((day) => day.isEmpty)) {
      return 'Not scheduled';
    }

    final today = now.weekday - 1;
    final nowMinutes = now.hour * 60 + now.minute;

    // Search today first, then the following six days.
    for (var offset = 0; offset < 7; offset++) {
      final dayIndex = (today + offset) % 7;

      final starts = shifts[dayIndex]
          .where((minutes) => offset > 0 || minutes > nowMinutes)
          .toList()
        ..sort();

      if (starts.isEmpty) continue;

      final time = formatTime(starts.first);

      if (offset == 0) return 'Today $time';
      if (offset == 1) return 'Tomorrow $time';

      return '${days[dayIndex]} $time';
    }

    return 'Not scheduled';
  } catch (e) {
    print('getNextAvailable error: $e');
    return 'Error retrieving availability';
  }
}
