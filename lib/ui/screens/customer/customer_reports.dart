import 'package:material_ui/material_ui.dart';

class CustomerReports extends StatefulWidget {
  const CustomerReports({super.key});

  @override
  State<CustomerReports> createState() => _CustomerReportsState();
}

class _CustomerReportsState extends State<CustomerReports> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer Reports'),
      ),
      body: const Center(
        child: Text('Customer Reports Content'),
      ),
    );
  }
}
