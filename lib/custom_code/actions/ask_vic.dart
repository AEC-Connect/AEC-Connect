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

import 'package:flutter/material.dart';

import 'package:firebase_ai/firebase_ai.dart';

/// Sends [prompt] to Vic using the Gemini Developer API (free tier) through
/// Firebase AI Logic.
///
/// App Check and the signed-in user are attached automatically by the SDK.
///
/// Tries each model in order and returns the first non-empty reply, or null
/// if none of them answer.
Future<String?> askVic(String? prompt) async {
  if (prompt == null || prompt.trim().isEmpty) return null;

  const systemText =
      'You are a friendly assistant named Vic. Your goal is to help students '
      'find tutors who are on shift now and can substitute for the course '
      'they are trying to get help with.';

  const models = [
    'gemini-3.1-flash-lite',
    'gemini-flash-lite-latest',
    'gemini-2.5-flash',
    'gemini-3.5-flash',
  ];

  final ai = FirebaseAI.googleAI();

  for (final modelName in models) {
    try {
      final model = ai.generativeModel(
        model: modelName,
        systemInstruction: Content.system(systemText),
      );
      final response = await model.generateContent([Content.text(prompt)]);
      final text = response.text;
      if (text != null && text.trim().isNotEmpty) return text;
    } catch (e) {
      debugPrint('askVic: $modelName failed: $e');
    }
  }
  return null;
}
