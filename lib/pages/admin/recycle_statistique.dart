import 'package:application/auth/controller/recycle_controller.dart';
import 'package:application/auth/controller/recycle_statistique_controller.dart';
import 'package:application/pages/admin/dashboard_admin.dart';
import 'package:application/repository/recycle_repository/recycle_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class RecycleWasteStatsPage extends StatefulWidget {
  const RecycleWasteStatsPage({super.key});

  @override
  State<RecycleWasteStatsPage> createState() => _RecycleWasteStatsPageState();
}

class _RecycleWasteStatsPageState extends State<RecycleWasteStatsPage> {
  late Future<Map<String, Map<String, double>>> _wasteDataFuture;
  String? _selectedMonth;
  String? _selectedYear;
  List<String> _months = [];
  List<String> _years = [];

  @override
  void initState() {
    super.initState();
    _wasteDataFuture = RecycleRepository().getValidatedWasteData();
    _initializeMonthsAndYears();
  }

  Future<void> _initializeMonthsAndYears() async {
    Map<String, Map<String, double>> wasteData = await _wasteDataFuture;
    Set<String> monthYears = wasteData.keys.toSet();

    // Extract months and years
    _months = monthYears.map((e) => e.split(' ')[0]).toSet().toList();
    _years = monthYears.map((e) => e.split(' ')[1]).toSet().toList();

    setState(() {
      _selectedMonth = _months.isNotEmpty ? _months.first : null;
      _selectedYear = _years.isNotEmpty ? _years.first : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF81C784),
        title: const Text(
          'Graph des déchets transformés',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Get.offAll(() => const DashboardAdmin());
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: _selectedMonth,
                    hint: const Text("Select Month"),
                    onChanged: (value) {
                      setState(() {
                        _selectedMonth = value;
                      });
                    },
                    items: _months.map((String month) {
                      return DropdownMenuItem<String>(
                        value: month,
                        child: Text(month),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButton<String>(
                    value: _selectedYear,
                    hint: const Text("Select Year"),
                    onChanged: (value) {
                      setState(() {
                        _selectedYear = value;
                      });
                    },
                    items: _years.map((String year) {
                      return DropdownMenuItem<String>(
                        value: year,
                        child: Text(year),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: RecycleWasteChart(
                selectedMonth: _selectedMonth ?? '',
                selectedYear: _selectedYear ?? '',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
