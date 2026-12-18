import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/business_logic/providers/app_database_provider.dart';
import 'package:mobile_sales_app/business_logic/providers/day_end_provider.dart';
import 'package:mobile_sales_app/core/database/app_database.dart';
import 'package:mobile_sales_app/core/database/daos/dashboard_dao.dart';
import 'package:mobile_sales_app/core/services/day_end_status_service.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';
import 'package:mobile_sales_app/ui/screens/main/home_screen.dart';
import 'package:mobile_sales_app/ui/widgets/custom_button.dart';

class _FakeDashboardDao extends Fake implements DashboardDao {
  @override
  Future<DashboardMetrics> getDashboardMetrics() async {
    return const DashboardMetrics(
      dailySales: [0, 0, 0, 0, 0, 0, 0],
      dailyCollections: [0, 0, 0, 0, 0, 0, 0],
      totalSales: 0,
      totalCollections: 0,
      orderCount: 0,
      customerCount: 0,
    );
  }
}

class _FakeAppDatabase extends Fake implements AppDatabase {
  final _fakeDashboardDao = _FakeDashboardDao();

  @override
  DashboardDao get dashboardDao => _fakeDashboardDao;
}

class _FakeDayEndNotifier extends StateNotifier<DayEndState>
    implements DayEndNotifier {
  _FakeDayEndNotifier(super.state);

  void setStatus(DayEndStatus status) {
    state = state.copyWith(todayStatus: status);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets(
    'HomeScreen does not throw BoxConstraints crash when both day-ends complete',
    (tester) async {
      final notifier = _FakeDayEndNotifier(
        const DayEndState(
          isInitialized: true,
          todayStatus: DayEndStatus(
            salesCompleted: true,
            collectionsCompleted: false,
            date: '2026-12-12',
          ),
        ),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWithValue(_FakeAppDatabase()),
            dayEndProvider.overrideWith((ref) => notifier),
          ],
          child: const MaterialApp(home: HomeScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('New Day'), findsOneWidget);
      expect(find.text('Day End'), findsOneWidget);

      // Simulate Collections Day End completing while HomeScreen is mounted
      notifier.setStatus(
        const DayEndStatus(
          salesCompleted: true,
          collectionsCompleted: true,
          date: '2026-12-12',
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Start New Day'), findsOneWidget);
      expect(find.text('Start New Business Day'), findsNothing);
      expect(find.text('Day End'), findsOneWidget);

      final startButton = tester.widget<CustomButton>(
        find.widgetWithText(CustomButton, 'Start New Day'),
      );
      expect(startButton.backgroundColor, AppTheme.successGreen);
    },
  );
}
