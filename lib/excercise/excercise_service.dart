import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:string_similarity/string_similarity.dart';

import 'excercise_catalog_entry.dart';

/// Loads the bundled exercise catalog (assets/data/exercises.json) once
/// and provides fuzzy lookup so users can type loose exercise names
/// ("lat pull down") and get matched to the canonical catalog entry
/// ("Lat Pulldown") with its real primary/secondary muscle breakdown.
///
/// This is intentionally NOT a ChangeNotifier — the catalog is static
/// reference data loaded once at startup, not app state. Wrap it in a
/// simple Provider (not ChangeNotifierProvider) higher up the tree.
class ExerciseCatalogService {
  ExerciseCatalogService._();
  static final ExerciseCatalogService instance = ExerciseCatalogService._();

  List<ExerciseCatalogEntry> _catalog = [];
  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;
  List<ExerciseCatalogEntry> get all => List.unmodifiable(_catalog);

  /// Call once at app startup (e.g. in main() before runApp, or in a
  /// FutureBuilder/splash screen). Cheap — ~150KB asset, parses in
  /// milliseconds even on low-end devices.
  Future<void> load() async {
    if (_isLoaded) return;

    final raw = await rootBundle.loadString('lib/assets/data/exercises.json');
    final List<dynamic> jsonList = jsonDecode(raw) as List<dynamic>;

    _catalog = jsonList
        .map((e) => ExerciseCatalogEntry.fromJson(e as Map<String, dynamic>))
        .toList();
    _isLoaded = true;
  }

  /// Returns the single best match for [rawInput], or null if nothing
  /// clears [minConfidence]. Use this when you want a confident,
  /// automatic match (e.g. auto-filling muscle tags as the user types).
  ExerciseMatch? findBestMatch(String rawInput, {double minConfidence = 0.4}) {
    if (!_isLoaded || rawInput.trim().isEmpty) return null;

    final normalizedInput = _normalize(rawInput);
    String? bestId;
    double bestScore = 0;

    for (final entry in _catalog) {
      final score = normalizedInput.similarityTo(_normalize(entry.name));
      if (score > bestScore) {
        bestScore = score;
        bestId = entry.id;
      }
    }

    if (bestId == null || bestScore < minConfidence) return null;

    final matchedEntry = _catalog.firstWhere((e) => e.id == bestId);
    return ExerciseMatch(
      rawInput: rawInput,
      entry: matchedEntry,
      confidence: bestScore,
    );
  }

  /// Returns the top [topN] candidate matches, sorted by confidence
  /// descending. Use this for a "Did you mean...?" picker UI when you
  /// want the user to confirm rather than trust an automatic match —
  /// generally the better choice for a logging flow, since a wrong
  /// silent match quietly corrupts the weekly muscle-volume stats.
  List<ExerciseMatch> suggestMatches(String rawInput, {int topN = 3}) {
    if (!_isLoaded || rawInput.trim().isEmpty) return [];

    final normalizedInput = _normalize(rawInput);
    final scored = _catalog.map((entry) {
      final score = normalizedInput.similarityTo(_normalize(entry.name));
      return ExerciseMatch(rawInput: rawInput, entry: entry, confidence: score);
    }).toList();

    scored.sort((a, b) => b.confidence.compareTo(a.confidence));
    return scored.take(topN).toList();
  }

  /// Direct catalog lookup by id — use when re-hydrating a saved
  /// WorkoutLog that already stores a matchedCatalogId.
  ExerciseCatalogEntry? byId(String id) {
    try {
      return _catalog.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  String _normalize(String input) {
    return input
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s]'), '') // strip punctuation
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}
