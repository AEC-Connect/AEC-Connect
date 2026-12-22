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

/// Students are found by ID and tutors by email, both passed as [studentId].
/// [courseCode] is a course code for students, or a subject for tutors.
Future<String> checkInParticipant(
  String studentId,
  String name,
  String courseCode,
  String role,
) async {
  final isTutor = role == 'tutor';
  if (courseCode.isEmpty) {
    return isTutor
        ? 'Choose a subject first'
        : 'Choose a subject and class first';
  }
  final db = FirebaseFirestore.instance;
  try {
    QueryDocumentSnapshot<Map<String, dynamic>>? course;
    String subject = courseCode;
    if (!isTutor) {
      final courses = await db
          .collection('courses')
          .where('course_code', isEqualTo: courseCode)
          .limit(1)
          .get();
      if (courses.docs.isEmpty) return 'Class not found';
      course = courses.docs.first;
      subject = (course.data()['subject'] ?? '').toString();
    }

    final subjects = await db
        .collection('subjects')
        .where('abbreviation', isEqualTo: subject)
        .limit(1)
        .get();
    final subjectOpen = subjects.docs.isNotEmpty &&
        subjects.docs.first.data()['is_open'] == true;
    if (!subjectOpen) return '$subject is closed';
    if (course != null && course.data()['is_open'] != true) {
      return '$courseCode is closed';
    }

    await signOutEarlierDays();

    final users = await db
        .collection('users')
        .where(
          isTutor ? 'email' : 'student_information.studentID',
          isEqualTo: studentId,
        )
        .limit(1)
        .get();
    if (users.docs.isEmpty) {
      return 'No one found with that ${isTutor ? 'email' : 'ID'}';
    }
    final user = users.docs.first;
    final idNumber =
        (user.data()['student_information'] as Map?)?['studentID'] ?? '';

    final existing = await db
        .collection('drop_in_analytics')
        .where('user_ref', isEqualTo: user.reference)
        .where('status', isEqualTo: 'checked_in')
        .limit(1)
        .get();
    if (existing.docs.isNotEmpty) return '$name is already checked in';

    // A tutor brings every competency they have in the chosen subject.
    var competencies = <String>[];
    if (isTutor) {
      final roles = user.data()['user_roles'] as List? ?? [];
      if (!roles.contains('tutor')) return '$name is not a tutor';
      final results = await Future.wait([
        db.collection('tutors').where('name', isEqualTo: name).limit(1).get(),
        db.collection('courses').where('subject', isEqualTo: subject).get(),
      ]);
      final codes = results[1].docs.map((d) => d.data()['course_code']).toSet();
      if (results[0].docs.isNotEmpty) {
        competencies =
            (results[0].docs.first.data()['competencies'] as List? ?? [])
                .map((c) => c.toString().trim())
                .where(codes.contains)
                .toList();
      }
      if (competencies.isEmpty) return '$name has no $subject competencies';
    }

    // IDs start with the time so the lists show check-ins in order.
    final record = db
        .collection('drop_in_analytics')
        .doc('${DateTime.now().millisecondsSinceEpoch}-${user.id}');
    await record.set({
      'name': name,
      'student_id': idNumber,
      'user_ref': user.reference,
      'role': isTutor ? 'tutor' : 'student',
      'subject': subject,
      'subject_status_at_checkin': subjectOpen,
      'status': 'checked_in',
      'checked_in_time': FieldValue.serverTimestamp(),
      'checked_in_by': currentUserReference,
      if (isTutor) 'competencies': competencies,
      if (course != null) ...{
        'course_ref': course.reference,
        'section_id': courseCode,
        'tutor_available_at_checkin': await courseHasTutor(courseCode),
      },
    });
    FFAppState().sCheckInRef = record;
    return '';
  } catch (e) {
    return 'Check-in failed. Please try again.';
  }
}
