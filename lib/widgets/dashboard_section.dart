import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:tracking_system/provider/task_provider.dart';
import '../constants.dart';
import 'headline_section.dart';

class DashboardSection extends StatefulWidget {
  @override
  State<DashboardSection> createState() => _DashboardSectionState();
}

class _DashboardSectionState extends State<DashboardSection> {
  Future<void> getDataFromServer(BuildContext context) async {
    await context.read<TaskProvider>().getAllTask();
  }

  @override
  void initState() {
    getDataFromServer(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final List<ChartData> chartData = [
      ChartData(
          'Pending', context.watch<TaskProvider>().graph.pending, Colors.grey),
      ChartData('Complete', context.watch<TaskProvider>().graph.complete,
          Theme.of(context).primaryColor),
    ];
    return Card(
      elevation: 2,
      child: Column(
        children: [
          headLine(context, Icons.add_chart, "Dashboard"),
          SizedBox(
            width: double.infinity,
            height: 250,
            child: context.watch<TaskProvider>().listOfTaskColumns.isNotEmpty
                ? Column(
                    children: [
                      Expanded(
                        flex: 3,
                        child: SfCircularChart(series: <CircularSeries>[
                          // Render pie chart
                          PieSeries<ChartData, String>(
                            dataSource: chartData,
                            pointColorMapper: (ChartData data, _) => data.color,
                            xValueMapper: (ChartData data, _) => data.x,
                            yValueMapper: (ChartData data, _) => data.y,
                            //dataLabelSettings: const DataLabelSettings(isVisible: true),
                          ),
                        ]),
                      ),
                      Expanded(
                          flex: 1,
                          child: IntrinsicHeight(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      "${context.watch<TaskProvider>().graph.getComplete().round().toString()}%",
                                      style: txtBigStyle,
                                    ),
                                    Text(
                                      'Task Complete',
                                      style: txtThinStyle.copyWith(
                                          color: Colors.black),
                                    ),
                                  ],
                                ),
                                const Padding(
                                  padding: EdgeInsets.only(bottom: 30),
                                  child: VerticalDivider(
                                    thickness: 2,
                                  ),
                                ),
                                Column(
                                  children: [
                                    Text(
                                      "${context.watch<TaskProvider>().graph.getPending().round().toString()}%",
                                      style: txtBigStyle,
                                    ),
                                    Text(
                                      'Task Pending',
                                      style: txtThinStyle.copyWith(
                                          color: Colors.black),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )),
                    ],
                  )
                : const Center(child: Text('There is nothing to show your progress')),
          )
        ],
      ),
    );
  }
}

class ChartData {
  ChartData(this.x, this.y, [this.color]);
  final String x;
  final double y;
  final Color color;
}
