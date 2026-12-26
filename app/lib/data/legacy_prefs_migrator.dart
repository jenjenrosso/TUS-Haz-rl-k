import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/tus_models.dart';
import 'db/tus_database.dart';

class LegacyPrefsMigrator {
  LegacyPrefsMigrator(this._db);

  static const String migratedFlagKey = 'tus_pro_migrated_to_drift_v1';

  // TODO(v1.3.0): Eski shared_preferences ilerleme anahtarlarını geri dönüş
  // güvenliği tamamlandıktan sonra temizle.
  static const String legacyMcqAttemptsKey = 'tus_pro_mcq_attempts_v1';
  static const String legacyCardReviewsKey = 'tus_pro_card_reviews_v1';
  static const String legacyTfResultsKey = 'tus_pro_tf_results_v1';
  static const String legacyTfTimesKey = 'tus_pro_tf_times_v1';
  static const String legacyReadNotesKey = 'tus_pro_read_notes_v1';

  final TusDatabase _db;

  /// Eski `shared_preferences` ilerleme verilerini tek seferlik ve kayıpsız
  /// olarak Drift tablolarına taşır. Eski anahtarları SİLMEZ.
  Future<bool> migrateIfNeeded(SharedPreferences prefs) async {
    if (prefs.getBool(migratedFlagKey) ?? false) {
      return false;
    }

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final mcqAttempts = _readMcqAttempts(prefs);
    final cardReviews = _readCardReviews(prefs);
    final tfResults = _readTfResults(prefs);
    final tfTimes = _readTfTimes(prefs);
    final readNoteIds = _readNoteIds(prefs);

    await _db.transaction(() async {
      // Idempotans: bayrak sıfırlanıp tekrar çalışırsa log satırlarını çoğaltma.
      final existingLogs = await _db.select(_db.mcqAttemptLog).get();
      final existingLogKeys = existingLogs
          .map((e) => '${e.questionId}|${e.answeredAt}|${e.selectedIndex}')
          .toSet();

      await _db.batch((batch) {
        if (mcqAttempts.isNotEmpty) {
          batch.insertAllOnConflictUpdate(
            _db.mcqAttempts,
            mcqAttempts.map(
              (a) => McqAttemptsCompanion.insert(
                questionId: a.questionId,
                selectedIndex: a.selectedIndex,
                isCorrect: a.isCorrect,
                eliminatedCount: a.eliminatedCount,
                secondsSpent: a.secondsSpent,
                autopsyType: Value(a.autopsyType?.name),
                answeredAt: a.timestampMs,
              ),
            ),
          );

          final newLogRows = mcqAttempts
              .where(
                (a) => !existingLogKeys
                    .contains('${a.questionId}|${a.timestampMs}|${a.selectedIndex}'),
              )
              .map(
                (a) => McqAttemptLogCompanion.insert(
                  questionId: a.questionId,
                  selectedIndex: a.selectedIndex,
                  isCorrect: a.isCorrect,
                  eliminatedCount: a.eliminatedCount,
                  secondsSpent: a.secondsSpent,
                  answeredAt: a.timestampMs,
                ),
              )
              .toList();
          if (newLogRows.isNotEmpty) {
            batch.insertAll(_db.mcqAttemptLog, newLogRows);
          }
        }

        if (cardReviews.isNotEmpty) {
          batch.insertAllOnConflictUpdate(
            _db.cardReviews,
            cardReviews.map(
              (r) => CardReviewsCompanion.insert(
                cardId: r.cardId,
                reps: r.reps,
                stabilityDays: r.stabilityDays,
                lastRating: r.lastRating,
                dueAt: r.dueTimestampMs,
                reviewedAt: nowMs,
              ),
            ),
          );
        }

        if (tfResults.isNotEmpty) {
          batch.insertAllOnConflictUpdate(
            _db.tfResults,
            tfResults.entries.map(
              (e) => TfResultsCompanion.insert(
                itemId: e.key,
                isCorrect: e.value,
                secondsSpent: Value(tfTimes[e.key]),
                answeredAt: nowMs,
              ),
            ),
          );
        }

        if (readNoteIds.isNotEmpty) {
          batch.insertAllOnConflictUpdate(
            _db.readNotes,
            readNoteIds.map(
              (id) => ReadNotesCompanion.insert(
                noteId: id,
                readAt: nowMs,
              ),
            ),
          );
        }
      });
    });

    await prefs.setBool(migratedFlagKey, true);
    return true;
  }

  List<McqAttempt> _readMcqAttempts(SharedPreferences prefs) {
    final map = _decodeObjectSafe(prefs, legacyMcqAttemptsKey);
    if (map == null) return const [];
    final items = <McqAttempt>[];
    map.forEach((key, value) {
      try {
        if (value is Map<String, dynamic>) {
          items.add(McqAttempt.fromJson(value));
        } else {
          debugPrint('LegacyPrefsMigrator: mcq[$key] atlandı (geçersiz tip).');
        }
      } catch (e) {
        debugPrint('LegacyPrefsMigrator: mcq[$key] atlandı: $e');
      }
    });
    return items;
  }

  List<CardReviewState> _readCardReviews(SharedPreferences prefs) {
    final map = _decodeObjectSafe(prefs, legacyCardReviewsKey);
    if (map == null) return const [];
    final items = <CardReviewState>[];
    map.forEach((key, value) {
      try {
        if (value is Map<String, dynamic>) {
          items.add(CardReviewState.fromJson(value));
        } else {
          debugPrint('LegacyPrefsMigrator: card[$key] atlandı (geçersiz tip).');
        }
      } catch (e) {
        debugPrint('LegacyPrefsMigrator: card[$key] atlandı: $e');
      }
    });
    return items;
  }

  Map<String, bool> _readTfResults(SharedPreferences prefs) {
    final map = _decodeObjectSafe(prefs, legacyTfResultsKey);
    if (map == null) return const {};
    final result = <String, bool>{};
    map.forEach((key, value) {
      if (value is bool) {
        result[key] = value;
      } else {
        debugPrint('LegacyPrefsMigrator: tf_results[$key] atlandı.');
      }
    });
    return result;
  }

  Map<String, int> _readTfTimes(SharedPreferences prefs) {
    final map = _decodeObjectSafe(prefs, legacyTfTimesKey);
    if (map == null) return const {};
    final result = <String, int>{};
    map.forEach((key, value) {
      if (value is num) {
        result[key] = value.toInt();
      } else {
        debugPrint('LegacyPrefsMigrator: tf_times[$key] atlandı.');
      }
    });
    return result;
  }

  Set<String> _readNoteIds(SharedPreferences prefs) {
    try {
      final list = prefs.getStringList(legacyReadNotesKey);
      if (list == null) return const {};
      return list.where((e) => e.trim().isNotEmpty).toSet();
    } catch (e) {
      debugPrint('LegacyPrefsMigrator: $legacyReadNotesKey okunamadı: $e');
      return const {};
    }
  }

  Map<String, dynamic>? _decodeObjectSafe(
    SharedPreferences prefs,
    String key,
  ) {
    try {
      final raw = prefs.getString(key);
      if (raw == null || raw.isEmpty) return null;
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        debugPrint('LegacyPrefsMigrator: $key JSON nesnesi değil, atlandı.');
        return null;
      }
      return decoded;
    } catch (e) {
      debugPrint('LegacyPrefsMigrator: $key bozuk JSON, atlandı: $e');
      return null;
    }
  }
}
