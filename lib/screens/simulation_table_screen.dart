import 'package:flutter/material.dart';
import '../models/simulation_record.dart';
import '../services/csv_loader.dart';

class SimulationTableScreen extends StatefulWidget {
  const SimulationTableScreen({Key? key}) : super(key: key);

  @override
  State<SimulationTableScreen> createState() => _SimulationTableScreenState();
}

class _SimulationTableScreenState extends State<SimulationTableScreen> {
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
              'Daily Simulation Data - 1987',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Date')),
                  DataColumn(label: Text('Start Elev (ft)')),
                  DataColumn(label: Text('End Elev (ft)')),
                  DataColumn(label: Text('Discharge (cfs)')),
                  DataColumn(label: Text('Power (MW)')),
                ],
                rows: records
                    .map((record) => DataRow(
                          cells: [
                            DataCell(Text(record.date)),
                            DataCell(Text(record.elevationStartFt.toStringAsFixed(1))),
                            DataCell(Text(record.elevationEndFt.toStringAsFixed(1))),
                            DataCell(Text(record.actualTurbineQCfs.toStringAsFixed(0))),
                            DataCell(Text(record.actualPowerMw.toStringAsFixed(1))),
                          ],
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Data Legend:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• Date: Calendar date in 1987',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    '• Start Elev: Elevation at beginning of day',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    '• End Elev: Elevation at end of day',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    '• Discharge: Turbine discharge in cubic feet per second',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    '• Power: Power generation in megawatts',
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