import 'package:application/auth/controller/collecte_controller.dart';
import 'package:application/auth/controller/collecte_statistique_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class WasteStatsPage extends StatefulWidget {
  const WasteStatsPage({super.key});

  @override
  _WasteStatsPageState createState() => _WasteStatsPageState();
}

class _WasteStatsPageState extends State<WasteStatsPage> {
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
        title: const Text('Déchets collecter'),
        backgroundColor: Colors.greenAccent,
      ),
      body: FutureBuilder<Map<String, Map<String, double>>>(
        future: _wasteDataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucune données trouvé'));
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
                        _selectedMonthYear!: snapshot.data![_selectedMonthYear!]!,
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