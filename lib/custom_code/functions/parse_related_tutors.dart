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

List<dynamic>? parseRelatedTutors(
  String? reply,
  List<dynamic>? onShiftTutors,
  String? courseCode,
) {
  // Turns Vic's reply ("Tutor Name | Related Course" per line, or NONE) into
  // suggestion items, keeping only tutors and courses that are really on shift.
  // Each item: name, relatedCourse, relatedText, minutesLeft, timeLeftText.
  final text = (reply ?? '').trim();
  final tutors = onShiftTutors ?? [];
  if (text.isEmpty || tutors.isEmpty) return [];

  String norm(String s) =>
      s.trim().toUpperCase().replaceAll(RegExp(r'\s+'), ' ');
  final target = norm(courseCode ?? '');

  final byName = <String, Map>{};
  for (final t in tutors) {
    if (t is! Map) continue;
    final name = (t['name'] ?? '').toString().trim();
    if (name.isNotEmpty) byName[name.toLowerCase()] = t;
  }

  String timeLeft(int minutes) {
    if (minutes < 60) return minutes.toString() + ' min left on shift';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    final hours = h.toString() + (h == 1 ? ' hr' : ' hrs');
    return m == 0
        ? hours + ' left on shift'
        : hours + ' ' + m.toString() + ' min left on shift';
  }

  final results = <dynamic>[];
  final seen = <String>{};
  for (final raw in text.split('\n')) {
    final line = raw
        .replaceAll('*', '')
        .replaceAll('`', '')
        .replaceFirst(RegExp(r'^\s*(?:[-•]|\d+[.)])\s*'), '')
        .trim();
    if (!line.contains('|')) continue;
    final parts = line.split('|');
    final key = parts[0].trim().toLowerCase();
    final course = norm(parts[1]);
    final tutor = byName[key];
    if (tutor == null || seen.contains(key) || course == target) continue;

    final comps = (tutor['competencies'] as List? ?? [])
        .map((c) => norm(c.toString()))
        .toList();
    if (!comps.contains(course)) continue;

    final minutes = (tutor['minutesLeft'] is num)
        ? (tutor['minutesLeft'] as num).toInt()
        : int.tryParse(tutor['minutesLeft']?.toString() ?? '') ?? 0;

    seen.add(key);
    results.add(<String, dynamic>{
      'name': tutor['name'].toString().trim(),
      'relatedCourse': course,
      'relatedText': 'Related Experience: ' + course,
      'minutesLeft': minutes,
      'timeLeftText': timeLeft(minutes),
    });
  }
  return results;
}
