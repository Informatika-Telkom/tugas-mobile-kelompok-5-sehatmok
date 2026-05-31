import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class WeeklyAttendanceChart extends StatelessWidget {
  final String filter;
  const WeeklyAttendanceChart({super.key, required this.filter});

  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 60,
        minY: 0,
        groupsSpace: 12,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (double value, TitleMeta meta) {
                const style = TextStyle(
                  color: AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                  fontSize: 10,
                );
                Widget text = const Text('', style: style);
                int index = value.toInt();

                if (filter == 'This Week') {
                  switch (index) {
                    case 0: text = const Text('Mon', style: style); break;
                    case 1: text = const Text('Tue', style: style); break;
                    case 2: text = const Text('Wed', style: style); break;
                    case 3: text = const Text('Thu', style: style); break;
                    case 4: text = const Text('Fri', style: style); break;
                    case 5: text = const Text('Sat', style: style); break;
                  }
                } else if (filter == 'This Month') {
                  switch (index) {
                    case 0: text = const Text('W1', style: style); break;
                    case 1: text = const Text('W2', style: style); break;
                    case 2: text = const Text('W3', style: style); break;
                    case 3: text = const Text('W4', style: style); break;
                  }
                } else if (filter == 'This Year') {
                  switch (index) {
                    case 0: text = const Text('Jan', style: style); break;
                    case 1: text = const Text('Feb', style: style); break;
                    case 2: text = const Text('Mar', style: style); break;
                    case 3: text = const Text('Apr', style: style); break;
                    case 4: text = const Text('May', style: style); break;
                    case 5: text = const Text('Jun', style: style); break;
                    case 6: text = const Text('Jul', style: style); break;
                    case 7: text = const Text('Aug', style: style); break;
                    case 8: text = const Text('Sep', style: style); break;
                    case 9: text = const Text('Oct', style: style); break;
                    case 10: text = const Text('Nov', style: style); break;
                    case 11: text = const Text('Dec', style: style); break;
                  }
                }

                return SideTitleWidget(
                  axisSide: meta.axisSide,
                  space: 4,
                  child: text,
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        gridData: FlGridData(
          show: true,
          checkToShowHorizontalLine: (value) => value % 20 == 0,
          getDrawingHorizontalLine: (value) => FlLine(
            color: AppColors.surfaceVariant,
            strokeWidth: 1,
            dashArray: [5, 5],
          ),
          drawVerticalLine: false,
        ),
        borderData: FlBorderData(show: false),
        barGroups: _getBarGroups(),
      ),
    );
  }

  List<BarChartGroupData> _getBarGroups() {
    if (filter == 'This Month') {
      return [
        _makeGroupData(0, 48, 2, width: 32),
        _makeGroupData(1, 45, 5, width: 32),
        _makeGroupData(2, 49, 1, width: 32),
        _makeGroupData(3, 40, 10, width: 32),
      ];
    } else if (filter == 'This Year') {
      return [
        _makeGroupData(0, 48, 2, width: 14),
        _makeGroupData(1, 45, 5, width: 14),
        _makeGroupData(2, 49, 1, width: 14),
        _makeGroupData(3, 40, 10, width: 14),
        _makeGroupData(4, 46, 4, width: 14),
        _makeGroupData(5, 30, 0, width: 14),
        _makeGroupData(6, 48, 2, width: 14),
        _makeGroupData(7, 45, 5, width: 14),
        _makeGroupData(8, 49, 1, width: 14),
        _makeGroupData(9, 40, 10, width: 14),
        _makeGroupData(10, 46, 4, width: 14),
        _makeGroupData(11, 30, 0, width: 14),
      ];
    }
    // Default: This Week
    return [
      _makeGroupData(0, 48, 2),
      _makeGroupData(1, 45, 5),
      _makeGroupData(2, 49, 1),
      _makeGroupData(3, 40, 10),
      _makeGroupData(4, 46, 4),
      _makeGroupData(5, 30, 0),
    ];
  }

  BarChartGroupData _makeGroupData(int x, double present, double late, {double width = 24}) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: present + late, // Total bar height
          color: AppColors.primaryContainer,
          width: width,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(4),
          ),
          rodStackItems: [
            BarChartRodStackItem(0, present, AppColors.primaryContainer), // Present portion
            BarChartRodStackItem(present, present + late, AppColors.secondaryContainer), // Late portion
          ],
        ),
      ],
    );
  }
}
