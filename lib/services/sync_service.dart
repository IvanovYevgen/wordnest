import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'progress_service.dart';

/// Syncs local progress to Firestore so data survives reinstalls.
class SyncService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final SharedPreferences _prefs;

  static const _lastSyncKey = 'last_sync_timestamp';

  SyncService(this._prefs);

  String? get _userId => FirebaseAuth.instance.currentUser?.uid;

  bool get canSync => _userId != null;

  DateTime? get lastSyncTime {
    final ts = _prefs.getInt(_lastSyncKey);
    return ts != null ? DateTime.fromMillisecondsSinceEpoch(ts) : null;
  }

  /// Upload local progress to Firestore.
  Future<void> uploadProgress(Map<int, WordProgress> progress) async {
    if (!canSync) return;

    final data = progress.map(
      (key, value) => MapEntry(key.toString(), value.toJson()),
    );

    await _firestore.collection('users').doc(_userId).set({
      'progress': data,
      'updatedAt': FieldValue.serverTimestamp(),
      'language': _prefs.getString('selected_language') ?? 'ru',
      'streak': _prefs.getInt('streak_count') ?? 0,
      'totalSessions': _prefs.getInt('total_sessions') ?? 0,
    }, SetOptions(merge: true));

    await _prefs.setInt(
      _lastSyncKey,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  /// Download progress from Firestore and merge with local.
  Future<Map<int, WordProgress>?> downloadProgress() async {
    if (!canSync) return null;

    final doc = await _firestore.collection('users').doc(_userId).get();
    if (!doc.exists || doc.data() == null) return null;

    final data = doc.data()!['progress'] as Map<String, dynamic>?;
    if (data == null) return null;

    return data.map(
      (key, value) => MapEntry(
        int.parse(key),
        WordProgress.fromJson(value as Map<String, dynamic>),
      ),
    );
  }

  /// Smart sync: merge local and remote, keep the more advanced progress.
  Future<Map<int, WordProgress>> syncProgress(
    Map<int, WordProgress> local,
  ) async {
    if (!canSync) return local;

    final remote = await downloadProgress();
    if (remote == null) {
      await uploadProgress(local);
      return local;
    }

    // Merge: for each word, keep whichever has higher box or more correct answers
    final merged = Map<int, WordProgress>.from(local);
    for (final entry in remote.entries) {
      final localWp = merged[entry.key];
      if (localWp == null) {
        merged[entry.key] = entry.value;
      } else {
        // Keep the more advanced progress
        if (entry.value.box > localWp.box ||
            (entry.value.box == localWp.box &&
                entry.value.correctCount > localWp.correctCount)) {
          merged[entry.key] = entry.value;
        }
      }
    }

    await uploadProgress(merged);
    return merged;
  }

  /// Save user profile info.
  Future<void> saveUserProfile() async {
    if (!canSync) return;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    await _firestore.collection('users').doc(_userId).set({
      'email': user.email,
      'displayName': user.displayName,
      'lastActive': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
