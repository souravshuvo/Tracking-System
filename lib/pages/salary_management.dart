import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/widgets/fft_widget.dart';
import 'package:tracking_system/widgets/refresh.dart';

import '../constants.dart';
import '../provider/salary_provider.dart';

class Salary extends StatefulWidget {
  static const String routeName = '/salary';

  @override
  State<Salary> createState() => _SalaryState();
}


class _SalaryState extends State<Salary> {

  Future<void> getDataFromServer(BuildContext context) async {
    await context.read<SalaryProvider>().getAllSalary();
  }

  @override
  void initState() {
    getDataFromServer(context);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return FFT(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Salary Sheet'),
        ),
        body: PullRefresh(
          onRefresh: (refreshController) async {
            await context.read<SalaryProvider>().getAllSalary();
            if (context.read<SalaryProvider>().statusCode == 200) {
              refreshController.refreshCompleted();
            } else {
              refreshController.refreshFailed();
            }
          },
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DataTable(
                  columnSpacing: 32,
                  columns: const [
                    DataColumn(label: Text('Date')),
                    DataColumn(label: Text('Duration')),
                    DataColumn(label: Text('Salary')),
                  ],
                  rows: context
                      .read<SalaryProvider>()
                      .listOfSalaryColumns // Loops through dataColumnText, each iteration assigning the value to element
                      .map(
                        ((element) => DataRow(
                              cells: <DataCell>[
                                DataCell(Text(element
                                    .date)), //Extracting from Map element the value
                                DataCell(Text(element.duration.toString())),
                                DataCell(Text(element.salary.toString())),
                              ],
                            )),
                      )
                      .toList(),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Text(
                      "Total Salary ",
                      style: txtTableResultStyle,
                    ),
                    Text('${context.read<SalaryProvider>().getTotalSalary()}',
                        style: txtTableResultStyle)
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
