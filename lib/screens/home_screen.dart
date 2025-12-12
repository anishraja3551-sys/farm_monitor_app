import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/dummy_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<double> tempData = DummyData.temperatureGraph;

    return Scaffold(
      appBar: AppBar(title: const Text("Farm Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Current Temperature",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "${DummyData.currentTemperature} °C",
                style: const TextStyle(fontSize: 30, color: Colors.blue),
              ),
            ),

            const SizedBox(height: 25),

            const Text("Temperature Graph",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

            const SizedBox(height: 15),

            Expanded(
              child: LineChart(
                LineChartData(
                  lineBarsData: [
                    LineChartBarData(
                      spots: tempData
                          .asMap()
                          .entries
                          .map((e) => FlSpot(e.key.toDouble(), e.value))
                          .toList(),
                      isCurved: true,
                      barWidth: 3,
                      color: Colors.blue,
                    )
                  ],
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/previous');
              },
              child: const Text("View Previous Temperature"),
            )
          ],
        ),
      ),
    );
  }
}
