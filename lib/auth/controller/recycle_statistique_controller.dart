import 'package:application/repository/recycle_repository/recycle_repository.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class RecycleWasteChart extends StatelessWidget {
  final String selectedMonth;
  final String selectedYear;

  const RecycleWasteChart({
    super.key,
    required this.selectedMonth,
    required this.selectedYear,
  }) : super();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, Map<String, double>>>(
      future: RecycleRepository().getValidatedWasteData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
              child: Text('Aucune donnée validée trouvée',
                  style: TextStyle(color: Colors.red, fontSize: 16)));
        } else {
          Map<String, Map<String, double>> wasteData = snapshot.data!;
          String selectedMonthYear = '$selectedMonth $selectedYear';
          Map<String, double> selectedData = wasteData[selectedMonthYear] ?? {};

          // Définir les couleurs pour chaque type de déchet
          Map<String, Color> wasteColors = {
            'Plastique': Colors.blue,
            'Verre': Colors.green,
            'Metal': Colors.red,
            'Organique': Colors.orange,
            'Papier': Colors.purple,
          };

          // Construire les barres du graphique
          List<BarChartGroupData> barGroups = [];
          int index = 0;
          selectedData.forEach((type, amount) {
            barGroups.add(
              BarChartGroupData(
                x: index,
                barRods: [
                  BarChartRodData(
                    toY: amount,
                    color: wasteColors[type] ?? Colors.grey,
                  ),
                ],
              ),
            );
            index++;
          });

          // Construire la légende
          List<Widget> legend = wasteColors.entries.map((entry) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 16,
                  height: 16,
                  color: entry.value,
                ),
                const SizedBox(width: 8),
                Text(
                    '${entry.key}: ${selectedData[entry.key]?.toStringAsFixed(2) ?? '0'} kg'),
              ],
            );
          }).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Container(
                  color: Colors.white, // Fond clair pour le graphique
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        barGroups: barGroups,
                        titlesData: FlTitlesData(
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                return Text(value.toString(),
                                    style: const TextStyle(
                                        color: Colors.black, fontSize: 10));
                              },
                            ),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                int index = value.toInt();
                                return index < selectedData.keys.length
                                    ? Text(selectedData.keys.elementAt(index),
                                        style: const TextStyle(
                                            color: Colors.black, fontSize: 10))
                                    : const Text('');
                              },
                            ),
                          ),
                        ),
                        gridData: const FlGridData(show: true),
                        borderData: FlBorderData(show: true),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Wrap(
                  spacing: 8.0,
                  runSpacing: 4.0,
                  children: legend,
                ),
              ),
            ],
          );
        }
      },
    );
  }
}
