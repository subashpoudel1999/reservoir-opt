import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/simulation_record.dart';
import '../services/csv_loader.dart';

class GuideCurveScreen extends StatefulWidget {
  const GuideCurveScreen({Key? key}) : super(key: key);

  @override
  State<GuideCurveScreen> createState() => _GuideCurveScreenState();
}

class _GuideCurveScreenState extends State<GuideCurveScreen> {
  List<SimulationRecord> records = [];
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

      final loadedRecords = dataRows
          .map((row) => SimulationRecord.fromCsv(row))
          .where((record) => record.actualTurbineQCfs > 0)
          .toList();

      setState(() {
        records = loadedRecords;
        isLoading = false;
      });
    } catch (e) {
      print('Error loading data: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (records.isEmpty) {
      return const Center(child: Text('No data available'));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Guide Curve: Elevation vs. Discharge Required',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 400,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toStringAsFixed(0),
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toStringAsFixed(0),
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: true),
                  minX: records.map((r) => r.elevationEndFt).reduce((a, b) => a < b ? a : b) - 2,
                  maxX: records.map((r) => r.elevationEndFt).reduce((a, b) => a > b ? a : b) + 2,
                  minY: records.map((r) => r.actualTurbineQCfs).reduce((a, b) => a < b ? a : b) * 0.8,
                  maxY: records.map((r) => r.actualTurbineQCfs).reduce((a, b) => a > b ? a : b) * 1.1,
                  lineBarsData: [
                    LineChartBarData(
                      spots: records
                          .map((record) => FlSpot(
                                record.elevationEndFt,
                                record.actualTurbineQCfs,
                              ))
                          .toList(),
                      isCurved: true,
                      color: Colors.blue,
                      barWidth: 3,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(show: false),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Guide Curve Interpretation:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• X-axis: Pool elevation (feet above sea level)',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    '• Y-axis: Required turbine discharge (cubic feet per second)',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    '• Shows relationship: As elevation drops, more water is needed to maintain 270 MW',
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