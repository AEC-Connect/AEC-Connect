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

Future<String> lookupStudentName(String studentId) async {
  final id = studentId.trim();
  if (id.isEmpty) {
    return '';
  }
  final snapshot = await FirebaseFirestore.instance
      .collection('users')
      .where('student_information.studentID', isEqualTo: id)
      .limit(1)
      .get();
  if (snapshot.docs.isEmpty) {
    return '';
  }
  final name = snapshot.docs.first.data()['display_name'];
  return (name is String && name.trim().isNotEmpty) ? name.trim() : id;
}
