import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class DiagnosticLogEntry {
  final DateTime timestamp;
  final String level; // ERROR, INFO
  final String category; // CRASH, API, PRINT, APP
  final String message;
  final String? stackTrace;

  const DiagnosticLogEntry({
    required this.timestamp,
    required this.level,
    required this.category,
    required this.message,
    this.stackTrace,
  });

  Map<String, dynamic> toJson() => {
    'timestamp': timestamp.toIso8601String(),
    'level': level,
    'category': category,
    'message': message,
    if (stackTrace != null && stackTrace!.isNotEmpty) 'stackTrace': stackTrace,
  };

  factory DiagnosticLogEntry.fromJson(Map<String, dynamic> json) {
    return DiagnosticLogEntry(
      timestamp:
          DateTime.tryParse(json['timestamp']?.toString() ?? '') ??
          DateTime.now(),
      level: json['level']?.toString() ?? 'ERROR',
      category: json['category']?.toString() ?? 'APP',
      message: json['message']?.toString() ?? '',
      stackTrace: json['stackTrace']?.toString(),
    );
  }

  String formatText() {
    final buffer = StringBuffer()
      ..writeln('[${timestamp.toIso8601String()}] [$level] [$category] $message');
    if (stackTrace != null && stackTrace!.trim().isNotEmpty) {
      buffer.writeln(stackTrace!.trim());
    }
    return buffer.toString();
  }
}

class AppDiagnosticLogger {
  static const int maxEntries = 300;
  static final AppDiagnosticLogger instance = AppDiagnosticLogger._();

  AppDiagnosticLogger._();

  final ListQueue<DiagnosticLogEntry> _entries = ListQueue<DiagnosticLogEntry>();
  File? _logFile;
  bool _initialized = false;
  bool _crashlyticsEnabled = false;
  Future<void> _writeQueue = Future<void>.value();

  /// Enables forwarding recorded logs and errors to Firebase Crashlytics.
  void enableCrashlytics() {
    _crashlyticsEnabled = true;
  }

  /// Initializes the logger and loads any persisted entries from disk.
  /// Pass [overrideDirectory] in unit tests.
  Future<void> init({Directory? overrideDirectory}) async {
    if (_initialized && overrideDirectory == null) return;

    try {
      final dir = overrideDirectory ?? await getApplicationDocumentsDirectory();
      _logFile = File('${dir.path}${Platform.pathSeparator}diagnostic_logs.jsonl');
      _entries.clear();

      if (await _logFile!.exists()) {
        final lines = await _logFile!.readAsLines();
        final start = lines.length > maxEntries ? lines.length - maxEntries : 0;
        for (int i = start; i < lines.length; i++) {
          final line = lines[i].trim();
          if (line.isEmpty) continue;
          try {
            final map = jsonDecode(line) as Map<String, dynamic>;
            _entries.addLast(DiagnosticLogEntry.fromJson(map));
          } catch (_) {
            // Skip malformed lines
          }
        }
        if (start > 0) {
          await _rewriteFile();
        }
      }
      _initialized = true;
    } catch (e) {
      debugPrint('AppDiagnosticLogger init failed: $e');
    }
  }

  void logError(
    String category,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    final combinedMessage =
        error != null && !message.contains(error.toString())
            ? '$message | $error'
            : message;

    final entry = DiagnosticLogEntry(
      timestamp: DateTime.now(),
      level: 'ERROR',
      category: category.toUpperCase(),
      message: combinedMessage,
      stackTrace: stackTrace?.toString(),
    );
    _record(entry);

    if (_crashlyticsEnabled) {
      try {
        final isFatal = entry.category == 'CRASH';
        FirebaseCrashlytics.instance.recordError(
          error ?? Exception(combinedMessage),
          stackTrace,
          reason: '[${entry.category}] $message',
          fatal: isFatal,
        );
      } catch (_) {
        // Ignore if Crashlytics is unavailable
      }
    }
  }

  void logInfo(String category, String message) {
    final entry = DiagnosticLogEntry(
      timestamp: DateTime.now(),
      level: 'INFO',
      category: category.toUpperCase(),
      message: message,
    );
    _record(entry);

    if (_crashlyticsEnabled) {
      try {
        FirebaseCrashlytics.instance.log('[${entry.category}] $message');
      } catch (_) {
        // Ignore if Crashlytics is unavailable
      }
    }
  }

  void _record(DiagnosticLogEntry entry) {
    _entries.addLast(entry);
    while (_entries.length > maxEntries) {
      _entries.removeFirst();
    }
    debugPrint('[${entry.category}] ${entry.message}');
    _appendToFile(entry);
  }

  void _appendToFile(DiagnosticLogEntry entry) {
    final file = _logFile;
    if (file == null) return;
    _writeQueue = _writeQueue.then((_) async {
      try {
        await file.writeAsString(
          '${jsonEncode(entry.toJson())}\n',
          mode: FileMode.append,
          flush: true,
        );
      } catch (_) {
        // Ignore disk write errors to avoid recursive logging
      }
    });
  }

  /// Waits for any pending disk writes to complete.
  Future<void> flush() => _writeQueue;

  Future<void> _rewriteFile() async {
    final file = _logFile;
    if (file == null) return;
    try {
      final content = _entries
          .map((e) => jsonEncode(e.toJson()))
          .join('\n');
      await file.writeAsString(
        content.isEmpty ? '' : '$content\n',
        mode: FileMode.write,
        flush: true,
      );
    } catch (_) {
      // Ignore
    }
  }

  /// Returns entries newest first, optionally filtered by [category].
  List<DiagnosticLogEntry> getLogs({String? category}) {
    final list = _entries.toList().reversed;
    if (category == null || category.isEmpty || category == 'ALL') {
      return list.toList();
    }
    final upper = category.toUpperCase();
    return list.where((e) => e.category == upper).toList();
  }

  Future<void> clearLogs() async {
    _entries.clear();
    final file = _logFile;
    if (file != null && await file.exists()) {
      await file.writeAsString('', mode: FileMode.write, flush: true);
    }
  }

  String exportAsText({String? category}) {
    final logs = getLogs(category: category);
    if (logs.isEmpty) return 'No diagnostic logs recorded.';
    return logs.map((e) => e.formatText()).join('\n---\n');
  }
}
