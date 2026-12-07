import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';

// final appDatabaseProvider = Provider<AppDatabase>((ref) {
//   return AppDatabase();
// });

final _dbInstance = AppDatabase(); // Singleton instance

final appDatabaseProvider = Provider<AppDatabase>((ref) => _dbInstance);
