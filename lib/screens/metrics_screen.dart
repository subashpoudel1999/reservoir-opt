import 'package:flutter/material.dart';
import '../models/simulation_record.dart';
import '../models/metrics.dart';
import '../services/csv_loader.dart';

class MetricsScreen extends StatefulWidget {
  const MetricsScreen({Key? key}) : super(key: key);

  @override
  State<MetricsScreen> createState() => _MetricsScreenState();
}

class _MetricsScreenState extends State<MetricsScreen> {
  ReservoirMetrics? metrics;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    try {
      final csvData = await CsvLoader.loadSimulationCsv(
          '8_Wolf_Creek_1987_Adaptive_Simulation.csv');

      if (csvData.isEmpty) {
        setState(() {
          isLoading = false;
        });
        return;
      }

      // Skip header row
      final dataRows = csvData.skip(1).toList();

      final records = dataRows
          .map((row) => SimulationRecord.fromCsv(row))
          .toList();

      final calculatedMetrics = ReservoirMetrics.fromRecords(records);

      setState(() {
        metrics = calculatedMetrics;
        isLoading = false;
      });
    } catch (e) {
      print('Error loading data: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  Widget _buildMetricCard(String title, String value, String unit, Color color) {
    return Card(
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withOpacity(0.7), color.withOpacity(0.3)],
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              unit,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (metrics == null) {
      return const Center(child: Text('No data available'));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Performance Metrics',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildMetricCard(
                  'Days at Full Power',
                  metrics!.daysAtFullPower.toStringAsFixed(1),
                  '%',
                  Colors.green,
                ),
                _buildMetricCard(
                  'Days Meeting Min Flow',
                  metrics!.daysMeetingMinFlow.toStringAsFixed(1),
                  '%',
                  Colors.blue,
                ),
                _buildMetricCard(
                  'Average Pool Elevation',
                  metrics!.avgPoolElevation.toStringAsFixed(1),
                  'ft',
                  Colors.orange,
                ),
                _buildMetricCard(
                  'Annual Energy Generation',
                  metrics!.annualEnergyMwh.toStringAsFixed(0),
                  'MWh',
                  Colors.purple,
                ),
              ],
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Interpretation:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '✓ Days at Full Power: Percentage of days where power output is ≥269 MW',
                    style: TextStyle(fontSize: 12),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '✓ Days Meeting Min Flow: Percentage of days where downstream flow ≥1000 cfs',
                    style: TextStyle(fontSize: 12),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '✓ Average Elevation: Mean pool elevation across the simulation year',
                    style: TextStyle(fontSize: 12),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '✓ Annual Energy: Total megawatt-hours generated per year',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}