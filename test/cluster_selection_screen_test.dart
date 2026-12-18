import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/business_logic/models/cluster.dart';
import 'package:mobile_sales_app/ui/screens/main/cluster_selection_screen.dart';

void main() {
  testWidgets(
    'ClusterSelectionScreen filters clusters, selects card, and pops result',
    (tester) async {
      final clusters = [
        Cluster(code: 'CL01', description: 'Colombo North'),
        Cluster(code: 'CL02', description: 'Kandy Central'),
      ];

      Cluster? poppedCluster;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              return Scaffold(
                body: ElevatedButton(
                  onPressed: () async {
                    poppedCluster = await Navigator.of(context).push<Cluster>(
                      MaterialPageRoute(
                        builder: (_) => ClusterSelectionScreen(clusters: clusters),
                      ),
                    );
                  },
                  child: const Text('Open'),
                ),
              );
            },
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Select Your Cluster'), findsOneWidget);
      expect(find.text('Colombo North'), findsOneWidget);
      expect(find.text('Kandy Central'), findsOneWidget);

      // Filter by search
      await tester.enterText(find.byType(TextField), 'Kandy');
      await tester.pumpAndSettle();
      expect(find.text('Colombo North'), findsNothing);
      expect(find.text('Kandy Central'), findsOneWidget);

      // Select Kandy Central and Continue
      await tester.tap(find.text('Kandy Central'));
      await tester.pumpAndSettle();
      expect(find.text('Continue with Kandy Central'), findsOneWidget);

      await tester.tap(find.text('Continue with Kandy Central'));
      await tester.pumpAndSettle();

      expect(poppedCluster?.code, 'CL02');
      expect(poppedCluster?.description, 'Kandy Central');
    },
  );
}
