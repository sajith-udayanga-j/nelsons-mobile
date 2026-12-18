import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/core/services/app_diagnostic_logger.dart';

void main() {
  group('AppDiagnosticLogger', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('diag_logger_test_');
      await AppDiagnosticLogger.instance.init(overrideDirectory: tempDir);
      await AppDiagnosticLogger.instance.clearLogs();
    });

    tearDown(() async {
      await AppDiagnosticLogger.instance.flush();
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('persists logs, filters by category, and exports formatted text', () async {
      final logger = AppDiagnosticLogger.instance;
      logger.logError('API', 'POST /mobile/check-item-stock failed', error: '500');
      logger.logError('PRINT', 'Bluetooth timeout');
      logger.logInfo('APP', 'Started');

      expect(logger.getLogs(), hasLength(3));
      expect(logger.getLogs(category: 'API'), hasLength(1));
      expect(logger.getLogs(category: 'PRINT'), hasLength(1));

      final exported = logger.exportAsText(category: 'API');
      expect(exported, contains('[API] POST /mobile/check-item-stock failed'));

      // Flush and re-init from disk to verify persistence
      await logger.flush();
      await logger.init(overrideDirectory: tempDir);
      expect(logger.getLogs(), hasLength(3));
    });

    test('caps stored entries at maxEntries', () async {
      final logger = AppDiagnosticLogger.instance;
      for (int i = 0; i < AppDiagnosticLogger.maxEntries + 25; i++) {
        logger.logInfo('APP', 'Entry $i');
      }

      final logs = logger.getLogs();
      expect(logs.length, AppDiagnosticLogger.maxEntries);
      expect(logs.first.message, 'Entry ${AppDiagnosticLogger.maxEntries + 24}');
    });
  });
}
