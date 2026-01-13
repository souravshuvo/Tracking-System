import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:jiffy/jiffy.dart';
import 'package:tracking_system/provider/attendence_provider.dart';
import 'package:tracking_system/widgets/refresh.dart';

class PunchHistory extends StatefulWidget {
  static const String routeName = '/punchHistory';

  @override
  State<PunchHistory> createState() => _PunchHistoryState();
}

class _PunchHistoryState extends State<PunchHistory> {
  Future<void> getDataFromServer() async {
    await context
        .read<AttendanceProvider>()
        .getPunchHistory(month: currentMonth.month, year: currentMonth.year);
  }

  Jiffy currentMonth = Jiffy();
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
          'Punch History',
        ),
      ),
      body: PullRefresh(
        onRefresh: (refreshController) async {
          await getDataFromServer();
          refreshController.refreshCompleted();
        },
        child: SingleChildScrollView(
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
                title:
                    Center(child: Text(currentMonth.format('MMMM, yyyy'))),
              ),
              context.watch<AttendanceProvider>().isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : DataTable(
                      columnSpacing: 5,
                      headingRowColor: MaterialStateColor.resolveWith(
                        (states) {
                          return Colors.grey.shade200;
                        },
                      ),
                      columns: const [
                        DataColumn(label: Text('Date')),
                        DataColumn(label: Text('In Time')),
                        DataColumn(label: Text('Out Time')),
                        DataColumn(label: Text('Working Hrs')),
                        DataColumn(label: Text('Status')),
                      ],
                      rows: context
                          .watch<AttendanceProvider>()
                          .listOfAllPunchColumns // Loops through dataColumnText, each iteration assigning the value to element
                          .map(
                        ((element) {
                          return DataRow(
                            cells: <DataCell>[
                              DataCell(Container(
                                  margin:
                                      const EdgeInsets.only(top: 5, bottom: 5),
                                  // width: 60,
                                  // height: 80,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey.shade500,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10))),
                                  child: Center(
                                      child: RichText(
                                    text: TextSpan(
                                      style: const TextStyle(
                                          color: Colors.black, fontSize: 30),
                                      children: <TextSpan>[
                                        TextSpan(
                                            text:
                                                "${Jiffy(element.date, 'MMM dd, yyyy').format('dd')}\n",
                                            style:  TextStyle(
                                                color: Colors.grey.shade800,
                                                fontWeight: FontWeight.w800)),
                                        TextSpan(
                                            text:
                                                Jiffy(element.date, 'MMM dd, yyyy').format('E'),style: TextStyle(fontWeight: FontWeight.w600,color: Colors.grey.shade600)),

                                      ],
                                    ),
                                    textScaleFactor: 0.5,
                                  )))), //Extracting from Map element the value
                              DataCell(Text(
                                element.inTime,
                                style: TextStyle(
                                    color: (element.status == 'Late' ||
                                            element.status == 'Late/Early' ||
                                            element.status == 'Late/In Time')
                                        ? Colors.red
                                        : Colors.green),
                                softWrap: true,
                              )),
                              DataCell(Text(
                                element.outTime,
                                softWrap: true,
                                style: TextStyle(
                                    color: (element.status == 'In Time/Early' ||
                                            element.status == 'Late/Early')
                                        ? Colors.red
                                        : Colors.green),
                              )),
                              DataCell(Text(
                                element.workingHour,
                                softWrap: true,
                              )),
                              DataCell(Text(
                                element.status,
                                softWrap: true,
                                style: TextStyle(
                                    color: (element.status == 'Late/Early' ||
                                            element.status == 'Late' ||
                                            element.status == 'Absent' ||
                                            element.status == 'Late/In Time' ||
                                            element.status == 'In Time/Early')
                                        ? Colors.red
                                        : Colors.green),
                              )),
                            ],
                          );
                        }),
                      ).toList(),
                    ),
              const SizedBox(
                height: 10,
              )
            ],
          ),
        ),
      ),
    );
  }
}
