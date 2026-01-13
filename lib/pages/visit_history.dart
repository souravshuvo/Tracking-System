import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:jiffy/jiffy.dart';
import 'package:tracking_system/provider/attendence_provider.dart';
import 'package:tracking_system/widgets/refresh.dart';

import '../provider/route_plan_provider.dart';

class VisitHistory extends StatefulWidget {
  static const String routeName = '/visitHistory';

  @override
  State<VisitHistory> createState() => _VisitHistoryState();
}

class _VisitHistoryState extends State<VisitHistory> {
  Future<void> getDataFromServer() async {
    await context.read<RoutePlanProvider>().getVisitHistory(month: currentMonth.month, year: currentMonth.year);

    await context
        .read<AttendanceProvider>()
        .getPunchHistory(month: currentMonth.month, year: currentMonth.year);
  }

  Jiffy currentMonth = Jiffy();
  int sl = 0;
  @override
  void initState() {
    getDataFromServer();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Visit History',
        ),
      ),
      body: PullRefresh(
        onRefresh: (refreshController) async {
          await getDataFromServer();
          refreshController.refreshCompleted();
        },
        child: context.watch<RoutePlanProvider>().totalVisitHistory != null
            ? SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ListTile(
                      leading: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new),
                        onPressed: () {
                          if (!context.read<AttendanceProvider>().isLoading) {
                            setState(() {
                              currentMonth.subtract(months: 1);
                              getDataFromServer();
                            });
                          }
                        },
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.arrow_forward_ios),
                        onPressed: () {
                          if (currentMonth.isBefore(Jiffy(), Units.MONTH) &&
                              !context.read<AttendanceProvider>().isLoading) {
                            setState(() {
                              currentMonth.add(months: 1);
                              getDataFromServer();
                            });
                          }
                        },
                      ),
                      title: Center(
                          child: Text(
                              // "(${context.watch<RoutePlanProvider>().totalVisitHistory.history.length}) - " +
                                  currentMonth.format('MMMM, yyyy'))),
                    ),
                    context.watch<AttendanceProvider>().isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : DataTable(
                            columnSpacing: 5,
                            showBottomBorder: false,
                            dividerThickness: 1.0,
                            headingRowColor: MaterialStateColor.resolveWith(
                              (states) {
                                return Colors.grey.shade200;
                              },
                            ),
                            columns: [
                                const DataColumn(
                                    label: Expanded(
                                        child: Text(
                                  'No',
                                  softWrap: true,
                                ))),
                                const DataColumn(
                                    label: Expanded(
                                        child: Text(
                                  'Name',
                                  softWrap: true,
                                ))),
                                const DataColumn(
                                    label: Expanded(
                                        child: Text(
                                  'Visits',
                                  softWrap: true,
                                ))),
                                for (var i = 0;
                                    i <
                                        context
                                            .read<RoutePlanProvider>()
                                            .totalVisitHistory
                                            .ttlWeek;
                                    i++)
                                  DataColumn(label: Text('w${i + 1}')),
                                const DataColumn(
                                    label: Expanded(
                                        child: Text(
                                  'Last Visit',
                                  softWrap: true,
                                ))),
                              ],
                            rows: [
                                for (var history in context
                                    .read<RoutePlanProvider>()
                                    .totalVisitHistory
                                    .history)
                                  DataRow(cells: [
                                    DataCell(Text(history.customerNumber)),
                                    DataCell(Text(history.customerName)),
                                    DataCell(Text("${history.ttlVisit}")),
                                    for (int i in history.weekVisitFrequency)
                                      DataCell(Text("$i")),
                                    DataCell(Text(history.lastVisit)),
                                  ])
                              ]),
                    const SizedBox(
                      height: 10,
                    )
                  ],
                ),
              )
            : const Center(child:  Text('No Visit')),
      ),
    );
  }
}
