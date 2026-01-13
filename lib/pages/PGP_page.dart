import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:jiffy/jiffy.dart';
import 'package:tracking_system/provider/attendence_provider.dart';
import 'package:tracking_system/widgets/refresh.dart';

class PGP extends StatefulWidget {
  static const String routeName = '/pgp';

  @override
  State<PGP> createState() => _PGPState();
}

class _PGPState extends State<PGP> {
  Future<void> getDataFromServer() async {
    await context
        .read<AttendanceProvider>()
        .getPgpHistory(month: currentMonth.month, year: currentMonth.year);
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
          'PGP',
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
                title: Center(child: Text(currentMonth.format('MMMM, yyyy'))),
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
                        DataColumn(
                            label: Expanded(flex: 1, child: Text('Date'))),
                        DataColumn(
                            label: Expanded(
                                flex: 3,
                                child: Text(
                                  'Cover Route',
                                  softWrap: true,
                                ))),
                        DataColumn(
                            label: Expanded(
                          flex: 1,
                          child: Text(
                            'Target Visit',
                            softWrap: true,
                          ),
                        )),
                        DataColumn(
                            label: Expanded(
                                flex: 1,
                                child: Text(
                                  'Target Distance',
                                  softWrap: true,
                                ))),
                        DataColumn(
                            label: Expanded(
                          flex: 1,
                          child: Text(
                            'Total Visit',
                            softWrap: true,
                          ),
                        )),
                        DataColumn(
                            label: Expanded(
                                flex: 1,
                                child: Text(
                                  'Total Distance',
                                  softWrap: true,
                                ))),
                      ],
                      rows: context
                          .watch<AttendanceProvider>()
                          .listOfAllPgpColumns // Loops through dataColumnText, each iteration assigning the value to element
                          .map(
                        ((element) {
                          return DataRow(
                            cells: <DataCell>[
                              DataCell(
                                Container(
                                  margin:
                                      const EdgeInsets.only(top: 5, bottom: 5),
                                  height: 60,
                                  width: 40,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey.shade500,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10))),
                                  child: Center(
                                    child: DragTarget<String>(
                                      builder: (
                                        BuildContext context,
                                        List<dynamic> accepted,
                                        List<dynamic> rejected,
                                      ) {
                                        return Draggable<String>(
                                          data: element.date,
                                          feedback: Container(
                                            height: 40,
                                            width: 40,
                                            decoration: const BoxDecoration(
                                                color: Colors.blue,
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10))),
                                            child:
                                                const Icon(Icons.change_circle),
                                          ),
                                          child: RichText(
                                            text: TextSpan(
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 30),
                                              children: <TextSpan>[
                                                TextSpan(
                                                    text:
                                                        "${Jiffy(element.date, 'MMM dd, yyyy').format('dd')}\n",
                                                    style: TextStyle(
                                                        color: Colors
                                                            .grey.shade800,
                                                        fontWeight:
                                                            FontWeight.w800)),
                                                TextSpan(
                                                    text: Jiffy(element.date,
                                                            'MMM dd, yyyy')
                                                        .format('E'),
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: Colors
                                                            .grey.shade600)),
                                              ],
                                            ),
                                            textScaleFactor: 0.5,
                                          ),
                                        );
                                      },
                                      onWillAccept: (data) {
                                        return true;
                                      },
                                      onAccept: (data) {
                                        setState(() {
                                          showConfirmationDialog(
                                              context, data, element.date);
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ),

                              //Extracting from Map element the value

                              DataCell(Text(
                                element.route,
                                softWrap: true,
                              )),
                              DataCell(Text(
                                element.targetVisit.toString(),
                                softWrap: true,
                              )),
                              DataCell(Text(
                                element.targetDistance.toString(),
                                softWrap: true,
                              )),
                              DataCell(Text(
                                element.totalVisit.toString(),
                                softWrap: true,
                              )),
                              DataCell(Text(
                                element.targetDistance.toString(),
                                softWrap: true,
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

  void showConfirmationDialog(BuildContext context, var initial, var change) {
    // Create AlertDialog
    AlertDialog alert = AlertDialog(
      title: const Text('Schedule Change '),
      alignment: Alignment.center,
      actionsAlignment: MainAxisAlignment.spaceBetween,
      content: SingleChildScrollView(
          child: Text(
              'Are you Sure To change schedule with $initial to $change?')),
      actions: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          child: ElevatedButton(
            child: const Text("No"),
            onPressed: () {
              Navigator.of(context).pop();
              //Toaster.error("Cancel Request");
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          child: ElevatedButton(
            child: const Text("Yes"),
            onPressed: () {
              context
                  .read<AttendanceProvider>()
                  .changeSchedule(initial, change);

              // print(initial);
              // print(change);

              Navigator.of(context).pop();
            },
          ),
        ),
      ],
    );

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}
