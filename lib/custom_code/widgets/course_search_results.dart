// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/components/course_card_widget.dart';
import 'package:flutter/material.dart';

class CourseSearchResults extends StatefulWidget {
  const CourseSearchResults({
    super.key,
    this.width,
    this.height,
    required this.searchText,
  });

  final double? width;
  final double? height;
  final String searchText;

  @override
  State<CourseSearchResults> createState() => _CourseSearchResultsState();
}

class _CourseSearchResultsState extends State<CourseSearchResults> {
  late final Stream<List<CoursesRecord>> _courses = queryCoursesRecord();

  String _normalize(String value) =>
      value.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return StreamBuilder<List<CoursesRecord>>(
      stream: _courses,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _message(theme, 'Search is unavailable. Please try again.');
        }
        if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(color: theme.primary),
          );
        }
        final query = _normalize(widget.searchText);
        final matches = query.isEmpty
            ? <CoursesRecord>[]
            : snapshot.data!
                .where((c) =>
                    _normalize(c.courseCode).contains(query) ||
                    _normalize(c.courseName).contains(query))
                .toList();
        if (matches.isEmpty) {
          return _message(theme, 'No courses found');
        }
        int rank(CoursesRecord c) =>
            _normalize(c.courseCode).contains(query) ? 0 : 1;
        matches.sort((a, b) {
          final byRank = rank(a).compareTo(rank(b));
          return byRank != 0 ? byRank : a.courseCode.compareTo(b.courseCode);
        });
        final shown = matches.take(25).toList();
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final course in shown)
              Padding(
                key: ValueKey('search_${course.reference.id}'),
                padding: const EdgeInsets.only(bottom: 12),
                child: CourseCardWidget(courseDoc: course),
              ),
          ],
        );
      },
    );
  }

  Widget _message(FlutterFlowTheme theme, String text) => Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(Icons.search_off_rounded,
                size: 40, color: theme.secondaryText),
            const SizedBox(height: 8),
            Text(
              text,
              textAlign: TextAlign.center,
              style: theme.titleSmall.copyWith(color: theme.secondaryText),
            ),
          ],
        ),
      );
}
