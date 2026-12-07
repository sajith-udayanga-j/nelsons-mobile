import 'package:flutter/material.dart';
import 'package:mobile_sales_app/business_logic/models/cluster.dart';
import 'package:mobile_sales_app/theme/apptheme.dart';

class ClusterSelectionScreen extends StatefulWidget {
  final List<Cluster> clusters;

  const ClusterSelectionScreen({
    super.key,
    required this.clusters,
  });

  @override
  State<ClusterSelectionScreen> createState() => _ClusterSelectionScreenState();
}

class _ClusterSelectionScreenState extends State<ClusterSelectionScreen> {
  Cluster? _selectedCluster;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Cluster')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Select a cluster to download its routes.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<Cluster>(
              initialValue: _selectedCluster,
              decoration: const InputDecoration(
                labelText: 'Cluster',
                border: OutlineInputBorder(),
              ),
              items: widget.clusters
                  .map(
                    (cluster) => DropdownMenuItem<Cluster>(
                      value: cluster,
                      child: Text('${cluster.code} - ${cluster.description}'),
                    ),
                  )
                  .toList(),
              onChanged: (cluster) {
                setState(() => _selectedCluster = cluster);
              },
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _selectedCluster == null
                  ? null
                  : () => Navigator.of(context).pop(_selectedCluster),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Next'),
            ),
          ],
        ),
      ),
    );
  }
}
