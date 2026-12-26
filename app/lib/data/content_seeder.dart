import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'db/tus_database.dart';

typedef AssetStringLoader = Future<String> Function(String assetPath);

class ContentSeeder {
  ContentSeeder(
    this._db, {
    AssetStringLoader? assetLoader,
    this.manifestPath = 'assets/data/content_manifest.json',
    this.assetDir = 'assets/data',
  }) : _assetLoader = assetLoader ?? rootBundle.loadString;

  static const String metaContentVersionKey = 'content_version';
  static const String metaSeededAtKey = 'seeded_at';
  static const int _deleteChunkSize = 500;

  final TusDatabase _db;
  final AssetStringLoader _assetLoader;
  final String manifestPath;
  final String assetDir;

  /// Manifest sürümü DB'deki sürümden farklıysa tüm içeriği tek transaction'da tohumlar.
  /// Sürüm aynıysa atlar ve `false` döner. Bozuk dosyada önceki içeriği korur.
  Future<bool> seedIfNeeded() async {
    try {
      final manifestRaw = await _assetLoader(manifestPath);
      final manifestDecoded = jsonDecode(manifestRaw);
      if (manifestDecoded is! Map<String, dynamic>) {
        throw const FormatException('content_manifest.json nesne olmalıdır.');
      }

      final versionRaw = manifestDecoded['contentVersion'];
      if (versionRaw is! num) {
        throw const FormatException('contentVersion sayısal olmalıdır.');
      }
      final contentVersion = versionRaw.toInt();

      final currentRow = await (_db.select(_db.contentMeta)
            ..where((t) => t.key.equals(metaContentVersionKey)))
          .getSingleOrNull();
      if (currentRow != null && currentRow.value == contentVersion.toString()) {
        return false;
      }

      final filesMap = manifestDecoded['files'];
      if (filesMap is! Map<String, dynamic>) {
        throw const FormatException('Manifest files alanı nesne olmalıdır.');
      }

      final mcqFiles = _readFileList(filesMap, 'mcq');
      final fcFiles = _readFileList(filesMap, 'flashcards');
      final tfFiles = _readFileList(filesMap, 'trueFalse');
      final noteFiles = _readFileList(filesMap, 'studyNotes');

      // Transaction açmadan önce tüm JSON dosyalarını okuyup doğrula.
      final mcqRows = await _loadMcqRows(mcqFiles);
      final fcRows = await _loadFlashcardRows(fcFiles);
      final tfRows = await _loadTrueFalseRows(tfFiles);
      final noteRows = await _loadStudyNoteRows(noteFiles);

      final mcqIds = mcqRows.map((r) => r.id.value).toSet();
      final fcIds = fcRows.map((r) => r.id.value).toSet();
      final tfIds = tfRows.map((r) => r.id.value).toSet();
      final noteIds = noteRows.map((r) => r.id.value).toSet();

      final seededAt = DateTime.now().toIso8601String();

      await _db.transaction(() async {
        await _db.batch((batch) {
          if (mcqRows.isNotEmpty) {
            batch.insertAllOnConflictUpdate(_db.mcqQuestions, mcqRows);
          }
          if (fcRows.isNotEmpty) {
            batch.insertAllOnConflictUpdate(_db.flashcards, fcRows);
          }
          if (tfRows.isNotEmpty) {
            batch.insertAllOnConflictUpdate(_db.trueFalseItems, tfRows);
          }
          if (noteRows.isNotEmpty) {
            batch.insertAllOnConflictUpdate(_db.studyNotes, noteRows);
          }
        });

        // Manifestten çıkarılan eski içerik satırlarını sil; ilerleme tablolarına dokunma.
        await _deleteMissingMcqs(mcqIds);
        await _deleteMissingFlashcards(fcIds);
        await _deleteMissingTrueFalses(tfIds);
        await _deleteMissingStudyNotes(noteIds);

        await _db.into(_db.contentMeta).insertOnConflictUpdate(
              ContentMetaCompanion.insert(
                key: metaContentVersionKey,
                value: contentVersion.toString(),
              ),
            );
        await _db.into(_db.contentMeta).insertOnConflictUpdate(
              ContentMetaCompanion.insert(
                key: metaSeededAtKey,
                value: seededAt,
              ),
            );
      });

      return true;
    } catch (e, st) {
      debugPrint('ContentSeeder hata (önceki içerik korundu): $e\n$st');
      return false;
    }
  }

  List<String> _readFileList(Map<String, dynamic> filesMap, String key) {
    final value = filesMap[key];
    if (value is! List) {
      throw FormatException('Manifest files.$key liste olmalıdır.');
    }
    final result = <String>[];
    for (final item in value) {
      if (item is! String || item.trim().isEmpty) {
        throw FormatException('Manifest files.$key geçersiz dosya adı içeriyor.');
      }
      result.add(item);
    }
    return result;
  }

  Future<List<Map<String, dynamic>>> _loadJsonObjects(
    List<String> fileNames,
  ) async {
    final items = <Map<String, dynamic>>[];
    for (final fileName in fileNames) {
      final path = '$assetDir/$fileName';
      final raw = await _assetLoader(path);
      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        throw FormatException('$path kök değeri JSON dizi olmalıdır.');
      }
      for (var i = 0; i < decoded.length; i++) {
        final entry = decoded[i];
        if (entry is! Map<String, dynamic>) {
          throw FormatException('$path[$i] nesne olmalıdır.');
        }
        items.add(entry);
      }
    }
    return items;
  }

  Future<List<McqQuestionsCompanion>> _loadMcqRows(List<String> files) async {
    final items = await _loadJsonObjects(files);
    final seenIds = <String>{};
    final rows = <McqQuestionsCompanion>[];
    for (var i = 0; i < items.length; i++) {
      final json = items[i];
      final id = _requireString(json, 'id', 'mcq[$i]');
      if (!seenIds.add(id)) {
        throw FormatException('Tekrarlayan MCQ id: $id');
      }
      final options = _requireList(json, 'options', id);
      final explanations = _requireList(json, 'optionExplanations', id);
      rows.add(
        McqQuestionsCompanion.insert(
          id: id,
          session: _requireString(json, 'session', id),
          branch: _requireString(json, 'branch', id),
          subtopic: _requireString(json, 'subtopic', id),
          difficulty: _requireInt(json, 'difficulty', id),
          isVignette: _requireBool(json, 'isVignette', id),
          hasNegativeStem: _requireBool(json, 'hasNegativeStem', id),
          frequencyTag: _requireString(json, 'frequencyTag', id),
          stem: _requireString(json, 'stem', id),
          optionsJson: jsonEncode(options),
          correctIndex: _requireInt(json, 'correctIndex', id),
          optionExplanationsJson: jsonEncode(explanations),
          trapNote: _requireString(json, 'trapNote', id),
          bridgeNote: _requireString(json, 'bridgeNote', id),
          reference: _requireString(json, 'reference', id),
          sortOrder: i,
        ),
      );
    }
    return rows;
  }

  Future<List<FlashcardsCompanion>> _loadFlashcardRows(
    List<String> files,
  ) async {
    final items = await _loadJsonObjects(files);
    final seenIds = <String>{};
    final rows = <FlashcardsCompanion>[];
    for (var i = 0; i < items.length; i++) {
      final json = items[i];
      final id = _requireString(json, 'id', 'flashcard[$i]');
      if (!seenIds.add(id)) {
        throw FormatException('Tekrarlayan flashcard id: $id');
      }
      rows.add(
        FlashcardsCompanion.insert(
          id: id,
          session: _requireString(json, 'session', id),
          branch: _requireString(json, 'branch', id),
          category: _requireString(json, 'category', id),
          frequencyTag: _requireString(json, 'frequencyTag', id),
          front: _requireString(json, 'front', id),
          back: _requireString(json, 'back', id),
          comparisonTip: _requireString(json, 'comparisonTip', id),
          reference: _requireString(json, 'reference', id),
          sortOrder: i,
        ),
      );
    }
    return rows;
  }

  Future<List<TrueFalseItemsCompanion>> _loadTrueFalseRows(
    List<String> files,
  ) async {
    final items = await _loadJsonObjects(files);
    final seenIds = <String>{};
    final rows = <TrueFalseItemsCompanion>[];
    for (var i = 0; i < items.length; i++) {
      final json = items[i];
      final id = _requireString(json, 'id', 'trueFalse[$i]');
      if (!seenIds.add(id)) {
        throw FormatException('Tekrarlayan trueFalse id: $id');
      }
      final rawSubtopic = json['subtopic'];
      if (rawSubtopic != null && rawSubtopic is! String) {
        throw FormatException('$id.subtopic metin veya null olmalıdır.');
      }
      rows.add(
        TrueFalseItemsCompanion.insert(
          id: id,
          session: _requireString(json, 'session', id),
          branch: _requireString(json, 'branch', id),
          subtopic: Value(rawSubtopic as String?),
          statement: _requireString(json, 'statement', id),
          isTrue: _requireBool(json, 'isTrue', id),
          explanation: _requireString(json, 'explanation', id),
          reference: _requireString(json, 'reference', id),
          sortOrder: i,
        ),
      );
    }
    return rows;
  }

  Future<List<StudyNotesCompanion>> _loadStudyNoteRows(
    List<String> files,
  ) async {
    final items = await _loadJsonObjects(files);
    final seenIds = <String>{};
    final rows = <StudyNotesCompanion>[];
    for (var i = 0; i < items.length; i++) {
      final json = items[i];
      final id = _requireString(json, 'id', 'studyNote[$i]');
      if (!seenIds.add(id)) {
        throw FormatException('Tekrarlayan studyNote id: $id');
      }
      final keyPoints = _requireList(json, 'keyPoints', id);
      final confusions = _requireList(json, 'confusions', id);
      final readingMinutes = (json['readingMinutes'] as num?)?.toInt() ?? 2;
      final bridgeNote = (json['bridgeNote'] as String?) ?? '';
      rows.add(
        StudyNotesCompanion.insert(
          id: id,
          session: _requireString(json, 'session', id),
          branch: _requireString(json, 'branch', id),
          subtopic: _requireString(json, 'subtopic', id),
          title: _requireString(json, 'title', id),
          readingMinutes: readingMinutes,
          frequencyTag: _requireString(json, 'frequencyTag', id),
          summaryLead: _requireString(json, 'summaryLead', id),
          keyPointsJson: jsonEncode(keyPoints),
          confusionsJson: jsonEncode(confusions),
          trapNote: _requireString(json, 'trapNote', id),
          bridgeNote: bridgeNote,
          reference: _requireString(json, 'reference', id),
          sortOrder: i,
        ),
      );
    }
    return rows;
  }

  Future<void> _deleteMissingMcqs(Set<String> keepIds) async {
    final existing = await (_db.selectOnly(_db.mcqQuestions)
          ..addColumns([_db.mcqQuestions.id]))
        .map((r) => r.read(_db.mcqQuestions.id)!)
        .get();
    final stale = existing.where((id) => !keepIds.contains(id)).toList();
    for (final chunk in _chunks(stale)) {
      await (_db.delete(_db.mcqQuestions)..where((t) => t.id.isIn(chunk))).go();
    }
  }

  Future<void> _deleteMissingFlashcards(Set<String> keepIds) async {
    final existing = await (_db.selectOnly(_db.flashcards)
          ..addColumns([_db.flashcards.id]))
        .map((r) => r.read(_db.flashcards.id)!)
        .get();
    final stale = existing.where((id) => !keepIds.contains(id)).toList();
    for (final chunk in _chunks(stale)) {
      await (_db.delete(_db.flashcards)..where((t) => t.id.isIn(chunk))).go();
    }
  }

  Future<void> _deleteMissingTrueFalses(Set<String> keepIds) async {
    final existing = await (_db.selectOnly(_db.trueFalseItems)
          ..addColumns([_db.trueFalseItems.id]))
        .map((r) => r.read(_db.trueFalseItems.id)!)
        .get();
    final stale = existing.where((id) => !keepIds.contains(id)).toList();
    for (final chunk in _chunks(stale)) {
      await (_db.delete(_db.trueFalseItems)..where((t) => t.id.isIn(chunk)))
          .go();
    }
  }

  Future<void> _deleteMissingStudyNotes(Set<String> keepIds) async {
    final existing = await (_db.selectOnly(_db.studyNotes)
          ..addColumns([_db.studyNotes.id]))
        .map((r) => r.read(_db.studyNotes.id)!)
        .get();
    final stale = existing.where((id) => !keepIds.contains(id)).toList();
    for (final chunk in _chunks(stale)) {
      await (_db.delete(_db.studyNotes)..where((t) => t.id.isIn(chunk))).go();
    }
  }

  Iterable<List<String>> _chunks(List<String> ids) sync* {
    for (var i = 0; i < ids.length; i += _deleteChunkSize) {
      final end = i + _deleteChunkSize;
      yield ids.sublist(i, end > ids.length ? ids.length : end);
    }
  }

  String _requireString(Map<String, dynamic> json, String key, String ctx) {
    final val = json[key];
    if (val is! String) {
      throw FormatException('$ctx.$key metin olmalıdır.');
    }
    return val;
  }

  int _requireInt(Map<String, dynamic> json, String key, String ctx) {
    final val = json[key];
    if (val is! num) {
      throw FormatException('$ctx.$key sayı olmalıdır.');
    }
    return val.toInt();
  }

  bool _requireBool(Map<String, dynamic> json, String key, String ctx) {
    final val = json[key];
    if (val is! bool) {
      throw FormatException('$ctx.$key bool olmalıdır.');
    }
    return val;
  }

  List<dynamic> _requireList(
    Map<String, dynamic> json,
    String key,
    String ctx,
  ) {
    final val = json[key];
    if (val is! List) {
      throw FormatException('$ctx.$key liste olmalıdır.');
    }
    return val;
  }
}
