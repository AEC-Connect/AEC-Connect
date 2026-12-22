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

Future<List<String>> getTutorEmails() async {
  try {
    final tutors = await FirebaseFirestore.instance
        .collection('users')
        .where('user_roles', arrayContains: 'tutor')
        .get();
    return tutors.docs
        .map((doc) => (doc.data()['email'] ?? '').toString())
        .where((email) => email.isNotEmpty)
        .toList()
      ..sort();
  } catch (e) {
    debugPrint('getTutorEmails failed: $e');
    return [];
  }
}
