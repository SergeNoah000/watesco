import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class WasteChart extends StatelessWidget {
  final Map<String, Map<String, double>> wasteData;

  const WasteChart({super.key, required this.wasteData});

  @override
  Widget build(BuildContext context) {
    List<String> months = wasteData.keys.toList();
    List<BarChartGroupData> barGroups = [];

    // Définir les couleurs pour chaque type de déchet
    Map<String, Color> wasteColors = {
      'Plastic': Colors.blue,
      'Glass': Colors.green,
      'Metal': Colors.red,
      'Organic': Colors.orange,
      'Paper': Colors.purple,
    };

    // Calculer les quantités totales pour chaque type de déchet
    Map<String, double> totalWasteQuantities = {};
    for (final type in wasteColors.keys) {
      totalWasteQuantities[type] = 0.0;
    }

    // Construire les barres du graphique
    for (int i = 0; i < months.length; i++) {
      Map<String, double> monthData = wasteData[months[i]]!;
      List<BarChartRodData> barRods = [];

      // Créer des barres pour chaque type de déchet
      wasteColors.forEach((type, color) {
        if (monthData.containsKey(type)) {
          double value = monthData[type]!;
          barRods.add(BarChartRodData(toY: value, color: color));
          totalWasteQuantities[type] =
              (totalWasteQuantities[type] ?? 0) + value;
        }
      });

      barGroups.add(
        BarChartGroupData(
          x: i,
          barRods: barRods,
        ),
      );
    }

    // Construire la légende
    List<Widget> legend = wasteColors.entries.map((entry) {
      return Row(
        children: [
          Container(
            width: 16,
            height: 16,
            color: entry.value,
          ),
          const SizedBox(width: 8),
          Text(
              '${entry.key}: ${totalWasteQuantities[entry.key]!.toStringAsFixed(2)} kg'),
        ],
      );
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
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
                      return index < months.length
                          ? Text(months[index],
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
}
