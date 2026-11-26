import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/seed_data.dart';
import '../models/document_models.dart';

class LocalStorageService extends ChangeNotifier {
  static const _kLoggedIn = 'dl_is_logged_in';
  static const _kProfile = 'dl_user_profile_v2';
  static const _kIssuedDocs = 'dl_issued_docs_v3';
  static const _kActivity = 'dl_activity_log_v1';
  static const _kRecentSearches = 'dl_recent_searches_v1';
  static const _kCredentials = 'dl_verifiable_credentials_v1';

  SharedPreferences? _prefs;
  bool _initialized = false;
  bool _isLoggedIn = true;
  UserProfile _profile = SeedData.defaultProfile;
  List<IssuedDocument> _issuedDocuments = List.of(SeedData.defaultIssuedDocuments);
  List<ActivityEntry> _activityLog = [];
  List<String> _recentSearches = [];
  List<Map<String, String>> _credentials = [];

  bool get isInitialized => _initialized;
  bool get isLoggedIn => _isLoggedIn;
  UserProfile get profile => _profile;
  List<IssuedDocument> get issuedDocuments => List.unmodifiable(_issuedDocuments);
  List<ActivityEntry> get activityLog => List.unmodifiable(_activityLog);
  List<String> get recentSearches => List.unmodifiable(_recentSearches);
  List<Map<String, String>> get verifiableCredentials =>
      List.unmodifiable(_credentials);

  Future<void> init() async {
    if (_initialized) return;
    _prefs = await SharedPreferences.getInstance();

    _isLoggedIn = _prefs!.getBool(_kLoggedIn) ?? true;

    final rawProfile = _prefs!.getString(_kProfile);
    if (rawProfile != null) {
      try {
        _profile = UserProfile.fromJson(
          jsonDecode(rawProfile) as Map<String, dynamic>,
        );
      } catch (_) {
        _profile = SeedData.defaultProfile;
        await _persistProfile();
      }
    } else {
      await _persistProfile();
    }

    final rawDocs = _prefs!.getString(_kIssuedDocs);
    if (rawDocs != null) {
      try {
        final decoded = jsonDecode(rawDocs) as List<dynamic>;
        final parsed = decoded
            .map((e) => IssuedDocument.fromJson(e as Map<String, dynamic>))
            .where(
              (d) =>
                  d.kind == DocumentKind.aadhaar ||
                  d.kind == DocumentKind.drivingLicense ||
                  d.kind == DocumentKind.pan,
            )
            .toList();
        if (parsed.length == 3) {
          _issuedDocuments = parsed;
        } else {
          _issuedDocuments = List.of(SeedData.defaultIssuedDocuments);
          await _persistIssuedDocs();
        }
      } catch (_) {
        _issuedDocuments = List.of(SeedData.defaultIssuedDocuments);
        await _persistIssuedDocs();
      }
    } else {
      await _persistIssuedDocs();
    }

    final rawAct = _prefs!.getString(_kActivity);
    if (rawAct != null) {
      try {
        final decoded = jsonDecode(rawAct) as List<dynamic>;
        _activityLog = decoded
            .map((e) => ActivityEntry.fromJson(e as Map<String, dynamic>))
            .toList();
      } catch (_) {
        _activityLog = [];
      }
    }
    if (_activityLog.isEmpty) {
      _activityLog = [
        const ActivityEntry(
          title: 'Issued Documents Synced',
          subtitle: 'Aadhaar, Driving License (UP) & PAN verified offline',
          timestamp: 'Today',
        ),
      ];
      await _persistActivity();
    }

    _recentSearches =
        _prefs!.getStringList(_kRecentSearches) ?? List.of(SeedData.trendingSearches);

    final rawCreds = _prefs!.getString(_kCredentials);
    if (rawCreds != null) {
      try {
        final decoded = jsonDecode(rawCreds) as List<dynamic>;
        _credentials = decoded
            .map((e) => Map<String, String>.from(e as Map))
            .toList();
      } catch (_) {
        _credentials = [];
      }
    }

    _initialized = true;
    notifyListeners();
  }

  bool verifyPin(String pin) => pin.trim() == SeedData.hardcodedPin;

  Future<bool> completeLogin({
    required String identifier,
    required String pin,
    bool viaAadhaar = false,
  }) async {
    if (!verifyPin(pin)) return false;
    _isLoggedIn = true;
    await _prefs?.setBool(_kLoggedIn, true);
    await logActivity(
      viaAadhaar ? 'Logged in via Aadhaar / VID' : 'Logged in via Mobile + PIN',
      identifier,
    );
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    await _prefs?.setBool(_kLoggedIn, false);
    await logActivity('Signed Out', 'Session cleared locally');
    notifyListeners();
  }

  Future<void> refreshIssuedDocuments() async {
    await logActivity(
      'Refreshed Issued Documents',
      'Offline cache verified (Aadhaar, Driving License, PAN)',
    );
    notifyListeners();
  }

  Future<void> updateMobile(String mobile) async {
    final cleaned = mobile.trim();
    if (cleaned.isEmpty) return;
    _profile = _profile.copyWith(mobile: cleaned);
    await _persistProfile();
    await logActivity('Updated Mobile Number', cleaned);
    notifyListeners();
  }

  Future<void> updateEmail(String email) async {
    final cleaned = email.trim();
    if (cleaned.isEmpty) return;
    _profile = _profile.copyWith(email: cleaned);
    await _persistProfile();
    await logActivity('Updated Email Address', cleaned);
    notifyListeners();
  }

  Future<void> addVerifiableCredential({
    required String title,
    required String source,
    required String docNumber,
  }) async {
    final exists = _credentials.any((c) => c['title'] == title);
    if (!exists) {
      _credentials.add({
        'title': title,
        'source': source,
        'docNumber': docNumber,
        'holder': _profile.name,
        'createdOn': '25/11/2026',
      });
      await _prefs?.setString(_kCredentials, jsonEncode(_credentials));
      await logActivity('Added Verifiable Credential', title);
      notifyListeners();
    }
  }

  Future<void> addRecentSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    _recentSearches.remove(trimmed);
    _recentSearches.insert(0, trimmed);
    if (_recentSearches.length > 8) {
      _recentSearches = _recentSearches.take(8).toList();
    }
    await _prefs?.setStringList(_kRecentSearches, _recentSearches);
    notifyListeners();
  }

  Future<void> logActivity(String title, String subtitle) async {
    final now = DateTime.now();
    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');
    _activityLog.insert(
      0,
      ActivityEntry(
        title: title,
        subtitle: subtitle,
        timestamp: '$hh:$mm',
      ),
    );
    if (_activityLog.length > 30) {
      _activityLog = _activityLog.take(30).toList();
    }
    await _persistActivity();
  }

  Future<void> _persistProfile() async {
    await _prefs?.setString(_kProfile, jsonEncode(_profile.toJson()));
  }

  Future<void> _persistIssuedDocs() async {
    await _prefs?.setString(
      _kIssuedDocs,
      jsonEncode(_issuedDocuments.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> _persistActivity() async {
    await _prefs?.setString(
      _kActivity,
      jsonEncode(_activityLog.map((e) => e.toJson()).toList()),
    );
  }
}
