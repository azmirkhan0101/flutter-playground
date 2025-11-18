import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 30),
            Container(
              height: 100,
              child: BarChart(
                BarChartData(
                  minY: 0,
                  maxY: 100,
                  barGroups: [
                    BarChartGroupData(
                      x: 10,
                      barRods: [
                        BarChartRodData(
                          toY: 39,
                          color: Colors.green,
                          width: 8,
                          borderRadius: BorderRadius.circular(0),
                          fromY: 0,
                        ),
                        BarChartRodData(
                          toY: 20,
                          color: Colors.red,
                          width: 8,
                          borderRadius: BorderRadius.circular(0),
                          fromY: 0,
                        ),
                      ],
                    ),
                    BarChartGroupData(
                      x: 10,
                      barRods: [
                        BarChartRodData(
                          toY: 39,
                          color: Colors.red,
                          width: 8,
                          borderRadius: BorderRadius.circular(0),
                          fromY: 0,
                        ),
                        BarChartRodData(
                          toY: 85,
                          color: Colors.green,
                          width: 8,
                          borderRadius: BorderRadius.circular(0),
                          fromY: 0,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: LineChart(
                LineChartData(
                  lineBarsData: [
                    LineChartBarData(
                      color: Colors.red,
                      isCurved: true,
                      curveSmoothness: 0.2,
                      spots: [
                        FlSpot(0, 0),
                        FlSpot(8, 2),
                        FlSpot(10, 10),
                        FlSpot(19, 15),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
                child: PieChart(
                  PieChartData(
                    centerSpaceRadius: 80,

                    startDegreeOffset: 180,
                    sections: [
                      PieChartSectionData(
                        value: 10,
                        color: Colors.deepPurple,
                        radius: 20,
                        titleStyle: TextStyle(color: Colors.white),
                      ),
                      PieChartSectionData(
                        value: 10,
                        color: Colors.transparent,
                        radius: 20,
                          showTitle: false
                      )
                    ]
                  )
                )
            ),

            Expanded(
              child: PieChart(
                PieChartData(
                  centerSpaceColor: Colors.transparent,
                  centerSpaceRadius: 5,
                  sectionsSpace: 2,
                  startDegreeOffset: 20,
                  sections: [
                    PieChartSectionData(color: Colors.green, value: 1),
                    PieChartSectionData(color: Colors.black, value: 1),
                    PieChartSectionData(color: Colors.blue, value: 10),
                    PieChartSectionData(color: Colors.orangeAccent, value: 1),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
