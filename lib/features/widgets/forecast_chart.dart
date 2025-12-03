import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:weather_mini_app/core/models.dart';

class ForecastChart extends StatelessWidget {
  final List<DailyForecast> data;
  final bool metric;
  const ForecastChart({super.key, required this.data, required this.metric});
  @override
  Widget build(BuildContext context) {
    final spots = <FlSpot>[];
    for (int i = 0; i < data.length; i++) {
      spots.add(FlSpot(i.toDouble(), data[i].temperature));
    }
    return SizedBox(
      height: 240,
      child: LineChart(
        LineChartData(
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              barWidth: 3,
              isCurved: true,
            ),
          ],
        ),
      ),
    );
  }
}
