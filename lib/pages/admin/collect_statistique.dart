import 'package:application/auth/controller/collecte_controller.dart';
import 'package:application/auth/controller/collecte_statistique_controller.dart';
import 'package:application/pages/admin/dashboard_admin.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WasteStatsPage extends StatefulWidget {
  const WasteStatsPage({super.key});

  @override
  WasteStatsPageState createState() => WasteStatsPageState();
}

class WasteStatsPageState extends State<WasteStatsPage> {
  late Future<Map<String, Map<String, double>>> _wasteDataFuture;
  String? _selectedMonthYear;
  late List<String> _months;

  @override
  void initState() {
    super.initState();
    _wasteDataFuture = CollectController().getAggregatedWasteData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF81C784),
        title: const Text(
          'Graph des déchets collectés',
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
      body: FutureBuilder<Map<String, Map<String, double>>>(
        future: _wasteDataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucune données trouvées'));
          } else {
            _months = snapshot.data!.keys.toList();
            _selectedMonthYear ??= _months.first;

            return Column(
              children: [
                DropdownButton<String>(
                  value: _selectedMonthYear,
                  items: _months.map((String monthYear) {
                    return DropdownMenuItem<String>(
                      value: monthYear,
                      child: Text(monthYear),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      _selectedMonthYear = newValue;
                    });
                  },
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: WasteChart(
                      wasteData: {
                        _selectedMonthYear!:
                            snapshot.data![_selectedMonthYear!]!,
                      },
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
