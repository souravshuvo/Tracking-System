import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/model/tour_history_model.dart';
import '../model/tour_approve_model.dart';
import '../provider/leave_provider.dart';
import '../utility/hex_color.dart';

class TourPage extends StatefulWidget {
  static const String routeName = '/tourManagement';

  @override
  State<TourPage> createState() => _TourPageState();
}

class _TourPageState extends State<TourPage> with TickerProviderStateMixin {
  final _keyForm = GlobalKey<FormState>();
  TextEditingController reasonInput = TextEditingController();

  TextEditingController dateInput = TextEditingController();
  TextEditingController date2Input = TextEditingController();

  TextEditingController startTimeInput = TextEditingController();
  TextEditingController endTimeInput = TextEditingController();

  TimeOfDay selectedTime;
  TimeOfDay selectedTime2;

  DateTime selectedDate = DateTime.now();
  DateTime selectedDate2;
  String dropdownValue;

  TabController _tabController;

  @override
  void dispose() {
    // TODO: implement dispose
    reasonInput.dispose();
    dateInput.dispose();
    date2Input.dispose();
    startTimeInput.dispose();
    endTimeInput.dispose();

    super.dispose();
  }

  void _saveForm() async {
    if (_keyForm.currentState.validate()) {
      _keyForm.currentState.save();
      int type;

      if (dropdownValue == 'Long Tour') {
        type = 1;
      } else if (dropdownValue == 'Short Tour') {
        type = 0;
      }

      await context.read<LeaveProvider>().applyForTour(
          context,
          type,
          selectedDate.toString(),
          selectedDate2.toString(),
          selectedTime,
          selectedTime2,
          reasonInput.text);
    }
  }

  Future<void> getDataFromServer(BuildContext context) async {
    await context.read<LeaveProvider>().getTourHistory();
    await context.read<LeaveProvider>().getTourApprove();
  }

  @override
  void initState() {
    // TODO: implement initState
    _tabController = TabController(vsync: this, length: 2);
    getDataFromServer(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Tour Management',
        ),
      ),
      body: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  Center(
                    child: InkWell(
                      onTap: () {
                        showTourHistory(context);
                      },
                      child: Container(
                        height: 82,
                        width: 82,
                        decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: BoxShape.circle),
                        child: const Icon(
                          Icons.history,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  context.watch<LeaveProvider>().listOfTourApprove.isNotEmpty
                      ? const Text(
                          'Tour Request',
                          style: TextStyle(fontSize: 18),
                        )
                      : Container(),
                  for (TourApproveModel tourApprove
                      in context.read<LeaveProvider>().listOfTourApprove)
                    Container(
                      width: double.infinity,
                      height: 140,
                      margin: const EdgeInsets.symmetric(
                          vertical: 6, horizontal: 5),
                      padding: const EdgeInsets.symmetric(
                          vertical: 1, horizontal: 3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          //                   <--- border color
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        //crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                tourApprove.name,overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: Colors.green, fontSize: 18),
                              ),
                              Container(
                                height: 27,
                                width: 110,
                                decoration: BoxDecoration(
                                    color: HexColor('FFEFC4'),
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(5)),
                                    //shape: BoxShape.rectangle,
                                    shape: BoxShape.rectangle),
                                child: Center(
                                    child: Text(
                                  tourApprove.type,
                                  style: TextStyle(color: HexColor('C29117')),
                                )),
                              ),
                              InkWell(
                                onTap: () async {
                                  await context
                                      .read<LeaveProvider>()
                                      .tourCancel(tourApprove.id);
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(top: 10),
                                  height: 40,
                                  width: 42,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(5)),
                                      //shape: BoxShape.rectangle,
                                      shape: BoxShape.rectangle),
                                  child: Icon(
                                    Icons.cancel_outlined,
                                    color: Colors.red.shade700,
                                    size: 22,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width:140,
                                child: Text(
                                  tourApprove.date,
                                  maxLines: 2,
                                  //style: txtLeaveStyle,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                  child: Text(
                                tourApprove.reason,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 5,
                                style: const TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w500),
                              )),
                              InkWell(
                                onTap: () async {
                                  await context
                                      .read<LeaveProvider>()
                                      .tourApprove(tourApprove.id);
                                },
                                child: Container(
                                  height: 40,
                                  width: 42,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(5)),
                                      //shape: BoxShape.rectangle,
                                      shape: BoxShape.rectangle),
                                  child: Icon(
                                    Icons.done,
                                    color: Colors.green.shade700,
                                    size: 22,
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    )
                ],
              ))),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            applyNewTour(context);
          },
          child: Container(
            height: 82,
            width: 82,
            decoration: BoxDecoration(
                color: Theme.of(context).primaryColor, shape: BoxShape.circle),
            child: const Icon(
              Icons.add,
              color: Colors.white,
              size: 24,
            ),
          )),
    );
  }

  applyNewTour(BuildContext context) {
    showDialog(
      context: context,
      //barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, setState) {
          return AlertDialog(
            //actionsPadding: EdgeInsets.only(top: 0),
            contentPadding: const EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 0.0),
            title: const Text(
              "Apply New Tour Request",
            ),
            content: SizedBox(
              height: MediaQuery.of(context).size.height / 2.4,
              child: Form(
                key: _keyForm,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          width: double.infinity,
                          height: 56,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: Colors.grey.shade200),
                          child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 10, right: 10),
                              child: DropdownButton<String>(
                                isExpanded: true,
                                underline: const SizedBox(),
                                hint: const Text('Tour Type'),
                                value: dropdownValue,
                                onChanged: (String newValue) {
                                  setState(() {
                                    dropdownValue = newValue;
                                  });
                                },
                                items: <String>[
                                  'Long Tour',
                                  'Short Tour'
                                ].map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                              ))),
                      TextFormField(
                        validator: (text) {
                          if (!(text.length > 5)) {
                            return "Please select date";
                          }
                          return null;
                        },
                        controller: dateInput,
                        decoration:
                            const InputDecoration(labelText: "Start Date"),
                        readOnly: true,
                        onTap: () async {
                          DateTime pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2021),
                              lastDate: DateTime(2050));

                          if (pickedDate != null) {
                            selectedDate = pickedDate;
                            String formattedDate =
                                DateFormat('dd MMMM yyyy').format(pickedDate);

                            setState(() {
                              dateInput.text = formattedDate;
                            });
                          }
                        },
                      ),
                      (dropdownValue == 'Long Tour')
                          ? TextFormField(
                              validator: (text) {
                                if (!(text.length > 5)) {
                                  return "Please select date";
                                }
                                return null;
                              },
                              controller: date2Input,
                              //editing controller of this TextField
                              decoration: const InputDecoration(
                                //icon of text field
                                labelText: "End Date",
                              ),
                              readOnly: true,
                              //set it true, so that user will not able to edit text
                              onTap: () async {
                                DateTime pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate: selectedDate,
                                    firstDate: selectedDate
                                        .subtract(const Duration(days: 0)),
                                    //DateTime.now() - not to allow to choose before today.
                                    lastDate: DateTime(2101));

                                if (pickedDate != null) {
                                  selectedDate2 =
                                      pickedDate; //pickedDate output format => 2021-03-10 00:00:00.000
                                  String formattedDate =
                                      DateFormat('dd MMMM yyyy')
                                          .format(pickedDate);
                                  context
                                      .read<LeaveProvider>()
                                      .daysBetween(selectedDate, selectedDate2);

                                  setState(() {
                                    date2Input.text = formattedDate;
                                  });
                                }
                              },
                            )
                          : Container(),
                      const SizedBox(
                        height: 5,
                      ),
                      (dropdownValue == 'Long Tour')
                          ? TextField(
                              enabled: false,
                              decoration: InputDecoration(
                                  //icon of text field
                                  labelText:
                                      "Total Days  \n \n ${context.watch<LeaveProvider>().totalDay}",
                                  labelStyle: TextStyle(
                                      color: Colors
                                          .grey.shade600) //label text of field
                                  ),
                            )
                          : Container(),
                      (dropdownValue == 'Short Tour')
                          ? TextFormField(
                              validator: (text) {
                                if (!(text.length > 5)) {
                                  return "Please select time";
                                }
                                return null;
                              },
                              controller: startTimeInput,
                              decoration: const InputDecoration(
                                  labelText: "Start Time"),
                              readOnly: true,
                              onTap: () async {
                                TimeOfDay pickedTime = await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                );

                                if (pickedTime != null) {
                                  selectedTime = pickedTime;

                                  setState(() {
                                    startTimeInput.text =
                                        pickedTime.format(context);
                                  });
                                }
                              },
                            )
                          : Container(),
                      (dropdownValue == 'Short Tour')
                          ? TextFormField(
                              validator: (text) {
                                if (!(text.length > 5)) {
                                  return "Please end time";
                                }
                                return null;
                              },
                              controller: endTimeInput,
                              decoration:
                                  const InputDecoration(labelText: "End Time"),
                              readOnly: true,
                              onTap: () async {
                                TimeOfDay pickedTime = await showTimePicker(
                                  context: context,
                                  initialTime: selectedTime,
                                );

                                if (pickedTime != null) {
                                  selectedTime2 = pickedTime;

                                  setState(() {
                                    endTimeInput.text =
                                        pickedTime.format(context);
                                  });
                                }
                              },
                            )
                          : Container(),
                      TextFormField(
                        controller: reasonInput,
                        validator: (text) {
                          if (!(text.length > 3)) {
                            return "Please give reason";
                          }
                          return null;
                        },
                        decoration: const InputDecoration(
                          labelText: "Reason",
                        ),
                        onTap: () {},
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              Container(
                width: double.infinity,
                height: 45,
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: ElevatedButton(
                  child: const Text('CONFIRM'),
                  onPressed: () {
                    _saveForm();
                  },
                ),
              ),
            ],
          );
        });
      },
    );
  }

  showTourHistory(BuildContext context) {
    showDialog(
      context: context,
      //barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            "Tour History",
          ),
          content: SizedBox(
            width: double.maxFinite,
            height: MediaQuery.of(context).size.height / 3.06,
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    color: Colors.grey.shade100,
                  ),
                  child: TabBar(
                    isScrollable: true,
                    labelPadding: const EdgeInsets.symmetric(horizontal: 53.0),
                    tabs: const [
                      Tab(
                        text: 'New',
                      ),
                      Tab(
                        text: 'All',
                      ),
                    ],
                    controller: _tabController,
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    dragStartBehavior: DragStartBehavior.down,
                    children: [
                      //new
                      Scrollbar(
                        //thumbVisibility: true,
                        thickness: 5,
                        radius: const Radius.circular(10),
                        child: context
                                .watch<LeaveProvider>()
                                .listOfTourHistory
                                .isNotEmpty
                            ? ListView(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                children: getAllTourList('New'),
                              )
                            : const Center(child: Text('No leave')),
                      ),
                      //All
                      Scrollbar(
                        //thumbVisibility: true,
                        thickness: 5,
                        radius: const Radius.circular(10),
                        child: context
                                .watch<LeaveProvider>()
                                .listOfTourHistory
                                .isNotEmpty
                            ? ListView(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                children: getAllTourList('all'),
                              )
                            : const Center(child: Text('No leave')),
                      ),
                    ],
                    controller: _tabController,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(left: 10, right: 10),
              height: 45,
              child: ElevatedButton(
                child: const Text('Close'),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  List<Container> getAllTourList(String type) {
    List<Container> allTourList = [];
    for (TourHistoryModel tour
        in context.read<LeaveProvider>().listOfTourHistory) {
      if (tour.status == 'Pending' || type == 'all') {
        allTourList.add(Container(
          width: double.infinity,
          //margin: const EdgeInsets.all(5),
          height: 105,
          margin: const EdgeInsets.symmetric(vertical: 6),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.grey.shade200,
              //                   <--- border color
              width: 1.0,
            ),
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ListTile(
                dense: true,
                visualDensity: const VisualDensity(vertical: -4.0),
                minVerticalPadding: 0,
                title: Text(tour.reason
                    //style: txtTableStyle,
                    ),
                trailing: Container(
                  height: 27,
                  width: 80,
                  decoration: BoxDecoration(
                      color: tour.status == "Approved"
                          ? Colors.green
                          : tour.status == "Pending"
                              ? Colors.yellow.shade800
                              : Colors.red,
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                      //shape: BoxShape.rectangle,
                      shape: BoxShape.rectangle),
                  child: Center(
                      child: Text(
                    tour.status,
                    style: TextStyle(color: Colors.red.shade50),
                  )),
                ),
              ),
              ListTile(
                // visualDensity: VisualDensity(horizontal: 0, vertical: 0),
                //dense: true,
                visualDensity: const VisualDensity(vertical: -4.0),
                minVerticalPadding: 0,

                title: Text(tour.startDate
                    //style: txtLeaveStyle,
                    ),
                trailing: Container(
                  height: 30,
                  width: 32,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                      //shape: BoxShape.rectangle,
                      shape: BoxShape.rectangle),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.grey.shade500,
                    size: 18,
                  ),
                ),
              )
            ],
          ),
        ));
      }
    }

    return allTourList;
  }
}
