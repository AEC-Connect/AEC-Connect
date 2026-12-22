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

import '/backend/api_requests/api_calls.dart';

/// Finds on-shift tutors with experience related to [courseCode].
///
/// Reads who is on shift at the moment of the tap, looks up each course's
/// catalog title through the Query URI Course API call, and asks Vic which
/// tutors are related and why using the course titles (codes are only used
/// when a title can't be found). Vic's answer is mapped back to course codes
/// and kept only for tutors still on shift and certified in those courses.
///
/// Each item: name, relatedCourse, relatedCourses, reason, relatedText
/// ("Related Experience: Title (CODE)" plus the reason on a second line),
/// minutesLeft, timeLeftText.
Future<List<dynamic>> findRelatedTutors(String? courseCode) async {
  final course = (courseCode ?? '').trim().toUpperCase();
  if (course.isEmpty) return [];

  final tutors = await getOnShiftTutors();
  if (tutors.isEmpty) return [];

  String compact(String code) =>
      code.toUpperCase().replaceAll(RegExp(r'\s+'), '');
  String simplify(String text) =>
      text.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

  // Catalog lookup: "MTH 141" -> "Calculus I", or null.
  Future<String?> catalogTitle(String code) async {
    try {
      final response = await QueryURICourseCall.call(courseCode: compact(code))
          .timeout(const Duration(milliseconds: 1200));
      final body = response.jsonBody;
      if (!response.succeeded || body is! List) return null;
      for (final item in body) {
        if (item is! Map) continue;
        final id = (item['__catalogCourseId'] ?? '').toString();
        if (compact(id) != compact(code)) continue;
        final title = (item['title'] ?? '').toString().trim();
        return title.isEmpty ? null : title;
      }
    } catch (e) {
      debugPrint('findRelatedTutors: catalog lookup for $code failed: $e');
    }
    return null;
  }

  final allCodes = <String>{course};
  for (final t in tutors) {
    if (t is! Map) continue;
    for (final c in (t['competencies'] as List? ?? [])) {
      final code = c.toString().trim().toUpperCase();
      if (code.isNotEmpty) allCodes.add(code);
    }
  }
  final lookupCodes = allCodes.take(30).toList();
  final titles = await Future.wait(lookupCodes.map(catalogTitle));
  final catalog = <String, String>{};
  for (var i = 0; i < lookupCodes.length; i++) {
    final title = titles[i];
    if (title != null) catalog[compact(lookupCodes[i])] = title;
  }

  // What Vic sees for a course: its title, or the code if no title was found.
  String label(String code) => catalog[compact(code)] ?? code;
  // What the student sees on the card: "Calculus I (MTH 141)".
  String display(String code) {
    final title = catalog[compact(code)];
    return title == null ? code : title + ' (' + code + ')';
  }

  final lines = <String>[];
  for (final t in tutors) {
    if (t is! Map) continue;
    final name = (t['name'] ?? '').toString().trim();
    final comps = (t['competencies'] as List? ?? [])
        .map((c) => c.toString().trim().toUpperCase())
        .where((c) => c.isNotEmpty && compact(c) != compact(course))
        .map(label)
        .join('; ');
    if (name.isEmpty || comps.isEmpty) continue;
    lines.add('- ' + name + ': ' + comps);
  }
  if (lines.isEmpty) return [];

  final target = label(course);
  final prompt = 'A student needs help with "' +
      target +
      '", but no tutor for that exact course is free right now. These are '
          'the only tutors on shift right now, with the courses they are '
          'certified to tutor (separated by semicolons):\n' +
      lines.join('\n') +
      '\n\nWhich of these tutors have experience in a course closely related '
          'to "' +
      target +
      '" (for example the same topic at a nearby or prerequisite level, or a '
          'closely related topic such as calculus and statistics)? Only choose '
          'tutors from the list above. Do not suggest a tutor whose courses '
          'are all unrelated.\n\n'
          'Reply ONLY with one line per match, best match first, in exactly '
          'this form:\nTutor Name | Course; Course | Reason\n'
          'Use the tutor name and course names exactly as listed above, only '
          'that tutor\'s related courses, most related first. The Reason is '
          'one short sentence (under 15 words) a student would understand, '
          'saying why that tutor can help with "' +
      target +
      '". If no tutor is a good match, reply with exactly: NONE';

  final reply = await askVic(prompt);
  if (reply == null || reply.trim().isEmpty) return [];

  // Each line: "Name | Course; Course | Reason". Map each course name back to
  // one of that tutor's course codes, pass the best one on for checking, and
  // remember the reason.
  final codePattern = RegExp(r'([A-Za-z]{2,4})\s*(\d{3}[A-Za-z]?)');
  final byName = <String, Map>{};
  for (final t in tutors) {
    if (t is! Map) continue;
    final name = (t['name'] ?? '').toString().trim().toLowerCase();
    if (name.isNotEmpty) byName[name] = t;
  }
  final cleaned = <String>[];
  final details = <String, Map<String, dynamic>>{};
  for (final raw in reply.split('\n')) {
    if (!raw.contains('|')) continue;
    final parts = raw.split('|');
    if (parts.length < 2) continue;
    final name = parts[0]
        .replaceAll('*', '')
        .replaceAll('`', '')
        .replaceFirst(RegExp(r'^\s*(?:[-•]|\d+[.)])\s*'), '')
        .trim();
    final tutor = byName[name.toLowerCase()];
    if (tutor == null || details.containsKey(name.toLowerCase())) continue;

    // That tutor's courses, findable by simplified title or by code.
    final owned = <String, String>{};
    for (final c in (tutor['competencies'] as List? ?? [])) {
      final code = c.toString().trim().toUpperCase();
      if (code.isEmpty || compact(code) == compact(course)) continue;
      owned[simplify(code)] = code;
      owned.putIfAbsent(simplify(label(code)), () => code);
    }

    final codes = <String>[];
    for (final piece in parts[1].split(RegExp(r'[;\n]'))) {
      final key = simplify(piece.replaceAll('*', ''));
      if (key.isEmpty) continue;
      String? code = owned[key];
      if (code == null) {
        final m = codePattern.firstMatch(piece);
        if (m != null) {
          code = owned[simplify(m.group(1)! + m.group(2)!)];
        }
      }
      if (code != null && !codes.contains(code)) codes.add(code);
    }
    if (codes.isEmpty) continue;

    var reason = parts.length > 2
        ? parts.sublist(2).join(' ').replaceAll('*', '').trim()
        : '';
    if (reason.length > 140) reason = reason.substring(0, 137).trim() + '...';
    details[name.toLowerCase()] = {'codes': codes, 'reason': reason};
    cleaned.add(name + ' | ' + codes.first);
  }

  final results = parseRelatedTutors(cleaned.join('\n'), tutors, course) ?? [];
  for (final item in results) {
    if (item is! Map) continue;
    final extra = details[(item['name'] ?? '').toString().trim().toLowerCase()];
    if (extra == null) continue;
    final codes = (extra['codes'] as List).cast<String>();
    final reason = extra['reason'] as String;
    item['relatedCourses'] = codes;
    item['reason'] = reason;
    item['relatedText'] = 'Related Experience: ' +
        codes.map(display).join(', ') +
        (reason.isEmpty ? '' : '\n' + reason);
  }
  return results;
}
