class SimulationRecord {
  final String date;
  final double elevationStartFt;
  final double elevationEndFt;
  final double targetElevationFt;
  final double inflowTrendOrPower;
  final double actualPowerMw;
  final double actualTurbineQCfs;
  final double spillwayQCfs;
  final double downstreamFlowCfs;

  SimulationRecord({
    required this.date,
    required this.elevationStartFt,
    required this.elevationEndFt,
    required this.targetElevationFt,
    required this.inflowTrendOrPower,
    required this.actualPowerMw,
    required this.actualTurbineQCfs,
    required this.spillwayQCfs,
    required this.downstreamFlowCfs,
  });

  factory SimulationRecord.fromCsv(List<dynamic> row) {
    return SimulationRecord(
      date: row[0].toString(),
      elevationStartFt: double.tryParse(row[1].toString()) ?? 0.0,
      elevationEndFt: double.tryParse(row[2].toString()) ?? 0.0,
      targetElevationFt: double.tryParse(row[3].toString()) ?? 0.0,
      inflowTrendOrPower: 0.0, // Column 4 is text in file 8, skip it
      actualPowerMw: double.tryParse(row[5].toString()) ?? double.tryParse(row[3].toString()) ?? 0.0,
      actualTurbineQCfs: double.tryParse(row[6].toString()) ?? double.tryParse(row[4].toString()) ?? 0.0,
      spillwayQCfs: double.tryParse(row[7].toString()) ?? 0.0,
      downstreamFlowCfs: double.tryParse(row[8].toString()) ?? 0.0,
    );
  }
}