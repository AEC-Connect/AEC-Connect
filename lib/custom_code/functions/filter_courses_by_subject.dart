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

/// Filters a list of course documents down to those in a given subject.
///
/// Compares the subject field to the subject code passed in (e.g. “MTH”),
/// ignoring case and surrounding spaces. Pure local filtering with no
/// database reads. Use it as the source for each subject’s list of classes.
List<CoursesRecord> filterCoursesBySubject(
  String subject,
  List<CoursesRecord> courseDocs,
) {
  final s = subject.trim().toUpperCase();
  return courseDocs.where((c) => c.subject.trim().toUpperCase() == s).toList();
//hello test
}
