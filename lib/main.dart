import 'package:flutter/material.dart';
import 'screens/guide_curve_screen.dart';
import 'screens/metrics_screen.dart';
import 'screens/simulation_table_screen.dart';

void main() {
  runApp(const ReservoirOptApp());
}

class ReservoirOptApp extends StatelessWidget {
  const ReservoirOptApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wolf Creek Optimization',
      theme: ThemeData(
        primaryColor: const Color(0xFF1E4D8C),
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E4D8C),
        ),
      ),
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wolf Creek Dam - Optimization Dashboard'),
        elevation: 2,
        backgroundColor: const Color(0xFF1E4D8C),
        foregroundColor: Colors.white,
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          GuideCurveScreen(),
          MetricsScreen(),
          SimulationTableScreen(),
        ],
      ),
      bottomNavigationBar: Material(
        color: Colors.white,
        child: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF1E4D8C),
          labelColor: const Color(0xFF1E4D8C),
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(
              icon: Icon(Icons.show_chart),
              text: 'Guide Curve',
            ),
            Tab(
              icon: Icon(Icons.dashboard),
              text: 'Metrics',
            ),
            Tab(
              icon: Icon(Icons.table_chart),
              text: 'Data Table',
            ),
          ],
        ),
      ),
    );
  }
}