import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

String? buildRelatedTutorPrompt(
  String? courseCode,
  List<dynamic>? onShiftTutors,
) {
  final course = (courseCode ?? '').trim().toUpperCase();
  final tutors = onShiftTutors ?? [];
  if (course.isEmpty || tutors.isEmpty) return null;

  final lines = <String>[];
  for (final t in tutors) {
    if (t is! Map) continue;
    final name = (t['name'] ?? '').toString().trim();
    final comps = (t['competencies'] as List? ?? [])
        .map((c) => c.toString().trim())
        .where((c) => c.isNotEmpty)
        .join(', ');
    if (name.isEmpty || comps.isEmpty) continue;
    lines.add('- ' + name + ': ' + comps);
  }
  if (lines.isEmpty) return null;

  return 'A student needs help with ' +
      course +
      ', but no tutor for that '
          'exact course is free right now. These tutors are on shift now, with '
          'the courses they are certified to tutor:\n' +
      lines.join('\n') +
      '\n\nWhich of these tutors have experience in a course closely related '
          'to ' +
      course +
      ' (for example the same subject at a nearby or '
          'prerequisite level, or a closely related subject such as MTH and '
          'STA)? Do not suggest a tutor whose courses are all unrelated.\n\n'
          'Reply ONLY with one line per match, best match first, in exactly this '
          'form:\nTutor Name | Related Course\n'
          'Use the tutor names and course codes exactly as listed above. '
          'If no tutor is a good match, reply with exactly: NONE';
}
