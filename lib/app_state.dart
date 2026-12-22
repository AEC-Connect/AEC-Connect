import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _sFirstName = prefs.getString('ff_sFirstName') ?? _sFirstName;
    });
    _safeInit(() {
      _sLastName = prefs.getString('ff_sLastName') ?? _sLastName;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  DateTime? _tsAuthFirstScreen =
      DateTime.fromMillisecondsSinceEpoch(1797397200000);
  DateTime? get tsAuthFirstScreen => _tsAuthFirstScreen;
  set tsAuthFirstScreen(DateTime? value) {
    _tsAuthFirstScreen = value;
  }

  bool _bAuthScreenViewLogged = false;
  bool get bAuthScreenViewLogged => _bAuthScreenViewLogged;
  set bAuthScreenViewLogged(bool value) {
    _bAuthScreenViewLogged = value;
  }

  String _sAuthVariantTemp = 'unassigned\n';
  String get sAuthVariantTemp => _sAuthVariantTemp;
  set sAuthVariantTemp(String value) {
    _sAuthVariantTemp = value;
  }

  String _sFirstName = '';
  String get sFirstName => _sFirstName;
  set sFirstName(String value) {
    _sFirstName = value;
    prefs.setString('ff_sFirstName', value);
  }

  String _sLastName = '';
  String get sLastName => _sLastName;
  set sLastName(String value) {
    _sLastName = value;
    prefs.setString('ff_sLastName', value);
  }

  bool _bTomasSignedOut = false;
  bool get bTomasSignedOut => _bTomasSignedOut;
  set bTomasSignedOut(bool value) {
    _bTomasSignedOut = value;
  }

  int _iMthInSession = 2;
  int get iMthInSession => _iMthInSession;
  set iMthInSession(int value) {
    _iMthInSession = value;
  }

  String _sSelName = '';
  String get sSelName => _sSelName;
  set sSelName(String value) {
    _sSelName = value;
  }

  String _sSelId = '';
  String get sSelId => _sSelId;
  set sSelId(String value) {
    _sSelId = value;
  }

  String _sSelClass = '';
  String get sSelClass => _sSelClass;
  set sSelClass(String value) {
    _sSelClass = value;
  }

  DocumentReference? _sCheckInRef =
      FirebaseFirestore.instance.doc('/drop_in_analytics/unset');
  DocumentReference? get sCheckInRef => _sCheckInRef;
  set sCheckInRef(DocumentReference? value) {
    _sCheckInRef = value;
  }

  /// Role being checked in.
  String _sSelRole = '';
  String get sSelRole => _sSelRole;
  set sSelRole(String value) {
    _sSelRole = value;
  }

  /// Shows the check-in success toast on the Check In page.
  bool _sShowToast = false;
  bool get sShowToast => _sShowToast;
  set sShowToast(bool value) {
    _sShowToast = value;
  }

  /// Tutor emails suggested by the tutor search bar.
  List<String> _sTutorEmails = [];
  List<String> get sTutorEmails => _sTutorEmails;
  set sTutorEmails(List<String> value) {
    _sTutorEmails = value;
  }

  void addToSTutorEmails(String value) {
    sTutorEmails.add(value);
  }

  void removeFromSTutorEmails(String value) {
    sTutorEmails.remove(value);
  }

  void removeAtIndexFromSTutorEmails(int index) {
    sTutorEmails.removeAt(index);
  }

  void updateSTutorEmailsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    sTutorEmails[index] = updateFn(_sTutorEmails[index]);
  }

  void insertAtIndexInSTutorEmails(int index, String value) {
    sTutorEmails.insert(index, value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
