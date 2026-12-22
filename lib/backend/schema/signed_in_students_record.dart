import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SignedInStudentsRecord extends FirestoreRecord {
  SignedInStudentsRecord._(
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

  // "check_in_time" field.
  DateTime? _checkInTime;
  DateTime? get checkInTime => _checkInTime;
  bool hasCheckInTime() => _checkInTime != null;

  // "course" field.
  DocumentReference? _course;
  DocumentReference? get course => _course;
  bool hasCourse() => _course != null;

  // "check_out_time" field.
  DateTime? _checkOutTime;
  DateTime? get checkOutTime => _checkOutTime;
  bool hasCheckOutTime() => _checkOutTime != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "is_checked_in" field.
  bool? _isCheckedIn;
  bool get isCheckedIn => _isCheckedIn ?? false;
  bool hasIsCheckedIn() => _isCheckedIn != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _studentId = snapshotData['student_id'] as String?;
    _checkInTime = snapshotData['check_in_time'] as DateTime?;
    _course = snapshotData['course'] as DocumentReference?;
    _checkOutTime = snapshotData['check_out_time'] as DateTime?;
    _user = snapshotData['user'] as DocumentReference?;
    _isCheckedIn = snapshotData['is_checked_in'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('signed_in_students');

  static Stream<SignedInStudentsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SignedInStudentsRecord.fromSnapshot(s));

  static Future<SignedInStudentsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => SignedInStudentsRecord.fromSnapshot(s));

  static SignedInStudentsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SignedInStudentsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SignedInStudentsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SignedInStudentsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SignedInStudentsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SignedInStudentsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createSignedInStudentsRecordData({
  String? name,
  String? studentId,
  DateTime? checkInTime,
  DocumentReference? course,
  DateTime? checkOutTime,
  DocumentReference? user,
  bool? isCheckedIn,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'student_id': studentId,
      'check_in_time': checkInTime,
      'course': course,
      'check_out_time': checkOutTime,
      'user': user,
      'is_checked_in': isCheckedIn,
    }.withoutNulls,
  );

  return firestoreData;
}

class SignedInStudentsRecordDocumentEquality
    implements Equality<SignedInStudentsRecord> {
  const SignedInStudentsRecordDocumentEquality();

  @override
  bool equals(SignedInStudentsRecord? e1, SignedInStudentsRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.studentId == e2?.studentId &&
        e1?.checkInTime == e2?.checkInTime &&
        e1?.course == e2?.course &&
        e1?.checkOutTime == e2?.checkOutTime &&
        e1?.user == e2?.user &&
        e1?.isCheckedIn == e2?.isCheckedIn;
  }

  @override
  int hash(SignedInStudentsRecord? e) => const ListEquality().hash([
        e?.name,
        e?.studentId,
        e?.checkInTime,
        e?.course,
        e?.checkOutTime,
        e?.user,
        e?.isCheckedIn
      ]);

  @override
  bool isValidKey(Object? o) => o is SignedInStudentsRecord;
}
