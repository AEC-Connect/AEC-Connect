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

/// Leaves signed_out_time and signed_out_by blank, since nobody signed them out.
Future<void> signOutEarlierDays() async {
  try {
    final db = FirebaseFirestore.instance;
    final open = await db
        .collection('drop_in_analytics')
        .where('status', isEqualTo: 'checked_in')
        .get();
    final now = DateTime.now();
    final midnight = DateTime(now.year, now.month, now.day);
    final batch = db.batch();
    for (final doc in open.docs) {
      final time = (doc.data()['checked_in_time'] as Timestamp?)?.toDate();
      if (time != null && time.isBefore(midnight)) {
        batch.update(doc.reference, {'status': 'signed_out'});
      }
    }
    await batch.commit();
  } catch (e) {
    debugPrint('signOutEarlierDays failed: $e');
  }
}
