import 'simulation_record.dart';

class ReservoirMetrics {
  final double daysAtFullPower;        // percentage
  final double daysMeetingMinFlow;     // percentage
  final double avgPoolElevation;       // feet
  final double annualEnergyMwh;        // MWh

  ReservoirMetrics({
    required this.daysAtFullPower,
    required this.daysMeetingMinFlow,
    required this.avgPoolElevation,
    required this.annualEnergyMwh,
  });

  factory ReservoirMetrics.fromRecords(List<SimulationRecord> records) {
    if (records.isEmpty) {
      return ReservoirMetrics(
        daysAtFullPower: 0,
        daysMeetingMinFlow: 0,
        avgPoolElevation: 0,
        annualEnergyMwh: 0,
      );
    }

    // Calculate days at full power (within 1 MW of 270 MW)
    int daysAtFullPowerCount = records
        .where((r) => (r.actualPowerMw - 270).abs() < 1.0)
        .length;
    double daysAtFullPowerPct = (daysAtFullPowerCount / records.length) * 100;

    // Calculate days meeting min flow (>= 1000 cfs)
    int daysMeetingMinFlowCount =
        records.where((r) => r.downstreamFlowCfs >= 1000).length;
    double daysMeetingMinFlowPct = (daysMeetingMinFlowCount / records.length) * 100;

    // Calculate average elevation
    double totalElevation = records.fold(0, (sum, r) => sum + r.elevationEndFt);
    double avgElevation = totalElevation / records.length;

    // Calculate annual energy (MW * 24 hours / 1000 to get MWh)
    double totalEnergy = records.fold(0, (sum, r) => sum + r.actualPowerMw);
    double annualEnergy = (totalEnergy * 24) / 1000;

    return ReservoirMetrics(
      daysAtFullPower: daysAtFullPowerPct,
      daysMeetingMinFlow: daysMeetingMinFlowPct,
      avgPoolElevation: avgElevation,
      annualEnergyMwh: annualEnergy,
    );
  }
}