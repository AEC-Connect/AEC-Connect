import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DropInAnalyticsRecord extends FirestoreRecord {
  DropInAnalyticsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "student_id" field.
  String? _studentId;
  String get studentId => _studentId ?? '';
  bool hasStudentId() => _studentId != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "checked_in_time" field.
  DateTime? _checkedInTime;
  DateTime? get checkedInTime => _checkedInTime;
  bool hasCheckedInTime() => _checkedInTime != null;

  // "signed_out_time" field.
  DateTime? _signedOutTime;
  DateTime? get signedOutTime => _signedOutTime;
  bool hasSignedOutTime() => _signedOutTime != null;

  // "user_ref" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "role" field.
  EnumRole? _role;
  EnumRole? get role => _role;
  bool hasRole() => _role != null;

  // "subject" field.
  String? _subject;
  String get subject => _subject ?? '';
  bool hasSubject() => _subject != null;

  // "course_ref" field.
  DocumentReference? _courseRef;
  DocumentReference? get courseRef => _courseRef;
  bool hasCourseRef() => _courseRef != null;

  // "section_id" field.
  String? _sectionId;
  String get sectionId => _sectionId ?? '';
  bool hasSectionId() => _sectionId != null;

  // "subject_status_at_checkin" field.
  bool? _subjectStatusAtCheckin;
  bool get subjectStatusAtCheckin => _subjectStatusAtCheckin ?? false;
  bool hasSubjectStatusAtCheckin() => _subjectStatusAtCheckin != null;

  // "tutor_available_at_checkin" field.
  bool? _tutorAvailableAtCheckin;
  bool get tutorAvailableAtCheckin => _tutorAvailableAtCheckin ?? false;
  bool hasTutorAvailableAtCheckin() => _tutorAvailableAtCheckin != null;

  // "competencies" field.
  List<String>? _competencies;
  List<String> get competencies => _competencies ?? const [];
  bool hasCompetencies() => _competencies != null;

  // "checked_in_by" field.
  DocumentReference? _checkedInBy;
  DocumentReference? get checkedInBy => _checkedInBy;
  bool hasCheckedInBy() => _checkedInBy != null;

  // "signed_out_by" field.
  DocumentReference? _signedOutBy;
  DocumentReference? get signedOutBy => _signedOutBy;
  bool hasSignedOutBy() => _signedOutBy != null;

  // "changed_by" field.
  DocumentReference? _changedBy;
  DocumentReference? get changedBy => _changedBy;
  bool hasChangedBy() => _changedBy != null;

  // "changed_at" field.
  DateTime? _changedAt;
  DateTime? get changedAt => _changedAt;
  bool hasChangedAt() => _changedAt != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _studentId = snapshotData['student_id'] as String?;
    _status = snapshotData['status'] as String?;
    _checkedInTime = snapshotData['checked_in_time'] as DateTime?;
    _signedOutTime = snapshotData['signed_out_time'] as DateTime?;
    _userRef = snapshotData['user_ref'] as DocumentReference?;
    _role = snapshotData['role'] is EnumRole
        ? snapshotData['role']
        : deserializeEnum<EnumRole>(snapshotData['role']);
    _subject = snapshotData['subject'] as String?;
    _courseRef = snapshotData['course_ref'] as DocumentReference?;
    _sectionId = snapshotData['section_id'] as String?;
    _subjectStatusAtCheckin =
        snapshotData['subject_status_at_checkin'] as bool?;
    _tutorAvailableAtCheckin =
        snapshotData['tutor_available_at_checkin'] as bool?;
    _competencies = getDataList(snapshotData['competencies']);
    _checkedInBy = snapshotData['checked_in_by'] as DocumentReference?;
    _signedOutBy = snapshotData['signed_out_by'] as DocumentReference?;
    _changedBy = snapshotData['changed_by'] as DocumentReference?;
    _changedAt = snapshotData['changed_at'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('drop_in_analytics');

  static Stream<DropInAnalyticsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DropInAnalyticsRecord.fromSnapshot(s));

  static Future<DropInAnalyticsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DropInAnalyticsRecord.fromSnapshot(s));

  static DropInAnalyticsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DropInAnalyticsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DropInAnalyticsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DropInAnalyticsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DropInAnalyticsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DropInAnalyticsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createDropInAnalyticsRecordData({
  String? name,
  String? studentId,
  String? status,
  DateTime? checkedInTime,
  DateTime? signedOutTime,
  DocumentReference? userRef,
  EnumRole? role,
  String? subject,
  DocumentReference? courseRef,
  String? sectionId,
  bool? subjectStatusAtCheckin,
  bool? tutorAvailableAtCheckin,
  DocumentReference? checkedInBy,
  DocumentReference? signedOutBy,
  DocumentReference? changedBy,
  DateTime? changedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'student_id': studentId,
      'status': status,
      'checked_in_time': checkedInTime,
      'signed_out_time': signedOutTime,
      'user_ref': userRef,
      'role': role,
      'subject': subject,
      'course_ref': courseRef,
      'section_id': sectionId,
      'subject_status_at_checkin': subjectStatusAtCheckin,
      'tutor_available_at_checkin': tutorAvailableAtCheckin,
      'checked_in_by': checkedInBy,
      'signed_out_by': signedOutBy,
      'changed_by': changedBy,
      'changed_at': changedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class DropInAnalyticsRecordDocumentEquality
    implements Equality<DropInAnalyticsRecord> {
  const DropInAnalyticsRecordDocumentEquality();

  @override
  bool equals(DropInAnalyticsRecord? e1, DropInAnalyticsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.studentId == e2?.studentId &&
        e1?.status == e2?.status &&
        e1?.checkedInTime == e2?.checkedInTime &&
        e1?.signedOutTime == e2?.signedOutTime &&
        e1?.userRef == e2?.userRef &&
        e1?.role == e2?.role &&
        e1?.subject == e2?.subject &&
        e1?.courseRef == e2?.courseRef &&
        e1?.sectionId == e2?.sectionId &&
        e1?.subjectStatusAtCheckin == e2?.subjectStatusAtCheckin &&
        e1?.tutorAvailableAtCheckin == e2?.tutorAvailableAtCheckin &&
        listEquality.equals(e1?.competencies, e2?.competencies) &&
        e1?.checkedInBy == e2?.checkedInBy &&
        e1?.signedOutBy == e2?.signedOutBy &&
        e1?.changedBy == e2?.changedBy &&
        e1?.changedAt == e2?.changedAt;
  }

  @override
  int hash(DropInAnalyticsRecord? e) => const ListEquality().hash([
        e?.name,
        e?.studentId,
        e?.status,
        e?.checkedInTime,
        e?.signedOutTime,
        e?.userRef,
        e?.role,
        e?.subject,
        e?.courseRef,
        e?.sectionId,
        e?.subjectStatusAtCheckin,
        e?.tutorAvailableAtCheckin,
        const ListEquality().hash(e?.competencies),
        e?.checkedInBy,
        e?.signedOutBy,
        e?.changedBy,
        e?.changedAt
      ]);

  @override
  bool isValidKey(Object? o) => o is DropInAnalyticsRecord;
}
