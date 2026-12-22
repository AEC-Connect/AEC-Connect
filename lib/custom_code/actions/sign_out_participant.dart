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

Future<void> signOutParticipant(
  BuildContext context,
  DocumentReference? recordRef,
  String? name,
) async {
  // Captured first: the row disappears as soon as the record closes.
  final messenger = ScaffoldMessenger.of(context);
  final theme = FlutterFlowTheme.of(context);
  var message = '${name ?? 'Check-in'} signed out';
  var ok = true;
  try {
    await recordRef!.update({
      'status': 'signed_out',
      'signed_out_time': FieldValue.serverTimestamp(),
      'signed_out_by': currentUserReference,
    });
  } catch (e) {
    ok = false;
    message = 'Sign out failed. Please try again.';
  }
  // Same look as the check-in toast, floated above the tab bar.
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(SnackBar(
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.fromLTRB(16, 0, 16, 88),
    duration: const Duration(seconds: 2),
    elevation: 0,
    backgroundColor: ok ? theme.primary : theme.error,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    content: Row(children: [
      Icon(ok ? Icons.check_circle_rounded : Icons.error_rounded,
          color: Colors.white, size: 20),
      const SizedBox(width: 8),
      Expanded(
          child: Text(message,
              style: theme.bodyMedium.copyWith(color: Colors.white))),
    ]),
  ));
}
