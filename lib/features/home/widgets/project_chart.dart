import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../projects/provider/project_provider.dart';

class ProjectChart extends StatelessWidget {
  const ProjectChart({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProjectProvider>(context);

    final projects = provider.projects;

    int flutter = 0;
    int web = 0;
    int backend = 0;
    int android = 0;
    int ios = 0;
    int other = 0;

    for (final project in projects) {
      final category = project.category.toLowerCase();

      if (category.contains("flutter")) {
        flutter++;
      } else if (category.contains("web")) {
        web++;
      } else if (category.contains("backend")) {
        backend++;
      } else if (category.contains("android")) {
        android++;
      } else if (category.contains("ios")) {
        ios++;
      } else {
        other++;
      }
    }

    final sections = <PieChartSectionData>[
      if (flutter > 0)
        PieChartSectionData(
          value: flutter.toDouble(),
          title: "$flutter",
          color: Colors.blue,
          radius: 75,
          titleStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

      if (web > 0)
        PieChartSectionData(
          value: web.toDouble(),
          title: "$web",
          color: Colors.green,
          radius: 75,
          titleStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

      if (backend > 0)
        PieChartSectionData(
          value: backend.toDouble(),
          title: "$backend",
          color: Colors.orange,
          radius: 75,
          titleStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

      if (android > 0)
        PieChartSectionData(
          value: android.toDouble(),
          title: "$android",
          color: Colors.purple,
          radius: 75,
          titleStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

      if (ios > 0)
        PieChartSectionData(
          value: ios.toDouble(),
          title: "$ios",
          color: Colors.red,
          radius: 75,
          titleStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

      if (other > 0)
        PieChartSectionData(
          value: other.toDouble(),
          title: "$other",
          color: Colors.grey,
          radius: 75,
          titleStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
    ];

    return Card(
      elevation: 5,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Projects Analytics",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              "Projects Distribution by Technology",
              style: TextStyle(color: Colors.grey.shade600),
            ),

            const SizedBox(height: 25),

            SizedBox(
              height: 270,
              child:
                  sections.isEmpty
                      ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.pie_chart_outline,
                            size: 70,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 15),
                          Text(
                            "No Data Available",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      )
                      : PieChart(
                        PieChartData(
                          centerSpaceRadius: 55,
                          sectionsSpace: 4,
                          borderData: FlBorderData(show: false),
                          pieTouchData: PieTouchData(enabled: true),
                          sections: sections,
                        ),
                      ),
            ),

            const SizedBox(height: 25),

            Wrap(
              spacing: 15,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                _legend(Colors.blue, "Flutter"),
                _legend(Colors.green, "Web"),
                _legend(Colors.orange, "Backend"),
                _legend(Colors.purple, "Android"),
                _legend(Colors.red, "iOS"),
                _legend(Colors.grey, "Other"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _legend(Color color, String title) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }
}
