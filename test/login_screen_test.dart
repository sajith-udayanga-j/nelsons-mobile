import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/business_logic/models/branch.dart';
import 'package:mobile_sales_app/business_logic/models/cluster.dart';
import 'package:mobile_sales_app/business_logic/providers/master_data_provider.dart';
import 'package:mobile_sales_app/ui/screens/auth/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeMasterDataNotifier extends MasterDataNotifier {
  int fetchBranchesCallCount = 0;
  String? lastFetchedCluster;

  _FakeMasterDataNotifier(super.ref, MasterDataState initial) {
    state = initial;
  }

  @override
  Future<void> fetchClusters() async {}

  @override
  Future<void> fetchBranches(String cluster) async {
    fetchBranchesCallCount++;
    lastFetchedCluster = cluster;
    state = state.copyWith(
      branches: [
        Branch(
          code: 'BR01',
          name: 'Main Branch',
          address: 'Colombo',
          phoneNumber: '0112345678',
        ),
      ],
    );
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpLoginAtSize(
    WidgetTester tester,
    Size size,
    _FakeMasterDataNotifier Function(Ref ref) builder,
  ) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          masterDataProvider.overrideWith((ref) => builder(ref)),
        ],
        child: const MaterialApp(home: LoginScreen()),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('auto-fetches branches for pre-selected cluster & renders ergonomic Activate Account button', (
    tester,
  ) async {
    late _FakeMasterDataNotifier fakeNotifier;
    final initialState = MasterDataState(
      clusters: [Cluster(code: 'CL01', description: 'Colombo')],
      selectedCluster: Cluster(code: 'CL01', description: 'Colombo'),
      branches: const [],
    );

    await pumpLoginAtSize(tester, const Size(390, 844), (ref) {
      fakeNotifier = _FakeMasterDataNotifier(ref, initialState);
      return fakeNotifier;
    });

    expect(fakeNotifier.fetchBranchesCallCount, 1);
    expect(fakeNotifier.lastFetchedCluster, 'CL01');

    final activateFinder = find.text('Activate Account');
    expect(activateFinder, findsOneWidget);
    final buttonBox = tester.getSize(
      find.ancestor(of: activateFinder, matching: find.byType(OutlinedButton)),
    );
    expect(buttonBox.height, greaterThanOrEqualTo(48));
  });

  testWidgets('renders cleanly on tablet portrait (768x1024) and landscape (1200x800)', (
    tester,
  ) async {
    final initialState = MasterDataState(
      clusters: [Cluster(code: 'CL01', description: 'Colombo')],
      selectedCluster: Cluster(code: 'CL01', description: 'Colombo'),
      branches: [
        Branch(
          code: 'BR01',
          name: 'Main Branch',
          address: 'Colombo',
          phoneNumber: '0112345678',
        ),
      ],
    );

    // Portrait tablet
    await pumpLoginAtSize(
      tester,
      const Size(768, 1024),
      (ref) => _FakeMasterDataNotifier(ref, initialState),
    );
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Activate Account'), findsOneWidget);

    // Landscape tablet
    await pumpLoginAtSize(
      tester,
      const Size(1200, 800),
      (ref) => _FakeMasterDataNotifier(ref, initialState),
    );
    expect(find.text('Empowering Your\nField Sales Team'), findsOneWidget);
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Activate Account'), findsOneWidget);
  });
}
