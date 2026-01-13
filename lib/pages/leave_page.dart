import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/constants.dart';
import 'package:tracking_system/model/leave_approve_model.dart';
import 'package:tracking_system/model/leave_history_model.dart';
import 'package:tracking_system/model/leave_model.dart';
import 'package:tracking_system/provider/leave_provider.dart';
import 'package:tracking_system/widgets/fft_widget.dart';
import 'package:tracking_system/widgets/refresh.dart';
import '../utility/hex_color.dart';

class Leave extends StatefulWidget {
  static const String routeName = '/leave';

  @override
  State<Leave> createState() => _LeaveState();
}

class _LeaveState extends State<Leave> with TickerProviderStateMixin {
  TabController _tabController;
  TabController _tabController2;
  DateTime selectedDate = DateTime.now();
  DateTime selectedDate2 = DateTime.now();

  final _keyForm = GlobalKey<FormState>();

  int _activeTabIndex = 0;

  TextEditingController dateInput = TextEditingController();
  TextEditingController date2Input = TextEditingController();
  TextEditingController reasonInput = TextEditingController();

  void _saveForm() async {
    if (_keyForm.currentState.validate()) {
      _keyForm.currentState.save();

      await context.read<LeaveProvider>().applyForLeave(context,
          _activeTabIndex + 1, selectedDate, selectedDate2, reasonInput.text);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    getDataFromServer(context).then((value) {
      _tabController = TabController(
          vsync: this,
          length: context.read<LeaveProvider>().leaveTypeList.length);

      _tabController.addListener(_setActiveTabIndex);

      _tabController2 = TabController(
          vsync: this,
          length: context.read<LeaveProvider>().leaveTypeList.length + 1);
    });

    dateInput.text = "";
    date2Input.text = "";
    reasonInput.text = "";

    super.initState();
  }

  Future<void> getDataFromServer(BuildContext context) async {
    await context.read<LeaveProvider>().getAllLeave();
    await context.read<LeaveProvider>().getLeaveHistory();
    await context.read<LeaveProvider>().getLeaveApprove();
  }

  void _setActiveTabIndex() {
    _activeTabIndex = _tabController.index;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tabController.dispose();
    _tabController2.dispose();
    dateInput.dispose();
    date2Input.dispose();
    reasonInput.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FFT(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Leave Status',
          ),
        ),
        body: PullRefresh(
          onRefresh: (refreshController) async {
            await context.read<LeaveProvider>().getAllLeave();
            await context.read<LeaveProvider>().getLeaveHistory();
            if (context.read<LeaveProvider>().statusCode == 200) {
              refreshController.refreshCompleted();
            } else {
              refreshController.refreshFailed();
            }
          },
          child: SingleChildScrollView(
              child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: context.watch<LeaveProvider>().leaveTypeList.isNotEmpty
                ? Column(
                    children: [
                      SizedBox(
                        height: 93,
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Center(
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Total",
                                        style: txtProfileStyle,
                                      ),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      Text(
                                          context
                                              .read<LeaveProvider>()
                                              .leaveModel
                                              .totalLeave
                                              .toString(),
                                          style: txtHeadline4Style)
                                    ],
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 20),
                                  child: VerticalDivider(
                                    thickness: 2,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Available",
                                        style: txtProfileStyle,
                                      ),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      Text(
                                          context
                                              .read<LeaveProvider>()
                                              .leaveModel
                                              .totalLeaveRemain
                                              .toString(),
                                          style: txtHeadline4Style.copyWith(
                                              color: Colors.green))
                                    ],
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 20),
                                  child: VerticalDivider(
                                    thickness: 2,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Used",
                                        style: txtProfileStyle,
                                      ),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      Text(
                                          context
                                              .read<LeaveProvider>()
                                              .leaveModel
                                              .totalLeaveSpent
                                              .toString(),
                                          style: txtHeadline4Style.copyWith(
                                              color: Colors.red))
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 28,
                      ),
                      InkWell(
                        onTap: () {
                          showLeaveHistory(context);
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
                      const SizedBox(
                        height: 28,
                      ),
                      SizedBox(
                          width: double.infinity,
                          height: MediaQuery.of(context).size.height / 3,
                          child: GridView.count(
                            primary: false,
                            padding: const EdgeInsets.all(20),
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            crossAxisCount: 2,
                            children: [
                              for (LeaveType item in context
                                  .read<LeaveProvider>()
                                  .leaveTypeList)
                                buildLeaveCard(item.leaveType,
                                    item.leaveConsumed, item.leaveAvailable),
                            ],
                          )),
                      context
                              .watch<LeaveProvider>()
                              .listOfLateApprove
                              .isNotEmpty
                          ? const Text(
                              'Leave Request',
                              style: TextStyle(fontSize: 18),
                            )
                          : Container(),
                      for (LeaveApproveModel leaveApprove
                          in context.read<LeaveProvider>().listOfLeaveApprove)
                        Container(
                          width: double.infinity,
                          height: 130,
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    leaveApprove.name,
                                    style: const TextStyle(
                                        color: Colors.green, fontSize: 18),
                                  ),
                                  Container(
                                    height: 27,
                                    width: 80,
                                    decoration: BoxDecoration(
                                        color: HexColor('FFEFC4'),
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(5)),
                                        //shape: BoxShape.rectangle,
                                        shape: BoxShape.rectangle),
                                    child: Center(
                                        child: Text(
                                      leaveApprove.type,
                                      style:
                                          TextStyle(color: HexColor('C29117')),
                                    )),
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      await context
                                          .read<LeaveProvider>()
                                          .leaveCancel(leaveApprove.id);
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
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width:150,
                                    child: Text(
                                      leaveApprove.date,
                                      maxLines: 2,
                                      softWrap: true,
                                      style: txtLeaveStyle,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(
                                      child: Text(
                                    leaveApprove.reason,
                                    maxLines: 5,
                                  )),
                                  InkWell(
                                    onTap: () async {
                                      await context
                                          .read<LeaveProvider>()
                                          .leaveApprove(leaveApprove.id);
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
                        ),
                    ],
                  )
                : Container(),
          )),
        ),
        floatingActionButton: FloatingActionButton(
            onPressed: () {
              applyNewLeave(context);
            },
            child: Container(
              height: 82,
              width: 82,
              decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  shape: BoxShape.circle),
              child: const Icon(
                Icons.add,
                color: Colors.white,
                size: 24,
              ),
            )),
      ),
    );
  }

  Container buildLeaveCard(String leaveType, int usedLeave, int available) {
    return Container(
      height: 150,
      width: MediaQuery.of(context).size.width / 2.3,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Theme.of(context).primaryColor,
          //                   <--- border color
          width: 1.0,
        ),
        //color: Colors.red,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              height: 58,
              width: 58,
              decoration: BoxDecoration(
                  color: Theme.of(context).backgroundColor,
                  shape: BoxShape.circle),
              child: Icon(
                Icons.energy_savings_leaf,
                color: Theme.of(context).primaryColor,
                size: 24,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              leaveType,
              style: txtLeaveTypeStyle,
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Available",
                      style:
                          txtLeaveStyle.copyWith(color: Colors.grey.shade700),
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Text('$available Days',
                        style: txtLeaveStyle.copyWith(color: Colors.green))
                  ],
                ),
                const VerticalDivider(
                  thickness: 3,
                  color: Colors.grey,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Used",
                      style:
                          txtLeaveStyle.copyWith(color: Colors.grey.shade700),
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Text('$usedLeave Days',
                        style: txtLeaveStyle.copyWith(color: Colors.red))
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  applyNewLeave(BuildContext context) {
    showDialog(
      context: context,
      //barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          //actionsPadding: EdgeInsets.only(top: 0),
          contentPadding: const EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 0.0),
          title: const Text(
            "Apply New Leave",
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
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                        color: Colors.grey.shade100,
                      ),
                      child: TabBar(
                        isScrollable: true,
                        labelPadding:
                            const EdgeInsets.symmetric(horizontal: 20.0),
                        tabs: [
                          for (LeaveType item
                              in context.read<LeaveProvider>().leaveTypeList)
                            Tab(
                              text: item.leaveType.toString(),
                            ),
                        ],
                        controller: _tabController,
                      ),
                    ),
                    TextFormField(
                      validator: (text) {
                        if (!(text.length > 5)) {
                          return "Please select date";
                        }
                        return null;
                      },
                      controller: dateInput,
                      decoration: const InputDecoration(labelText: "From"),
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
                    TextFormField(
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
                        labelText: "To",
                      ),
                      readOnly: true,
                      //set it true, so that user will not able to edit text
                      onTap: () async {
                        DateTime pickedDate = await showDatePicker(
                            context: context,
                            initialDate: selectedDate,
                            firstDate: selectedDate.subtract(Duration(days: 0)),
                            //DateTime.now() - not to allow to choose before today.
                            lastDate: DateTime(2101));

                        if (pickedDate != null) {
                          selectedDate2 =
                              pickedDate; //pickedDate output format => 2021-03-10 00:00:00.000
                          String formattedDate =
                              DateFormat('dd MMMM yyyy').format(pickedDate);
                          context
                              .read<LeaveProvider>()
                              .daysBetween(selectedDate, selectedDate2);

                          setState(() {
                            date2Input.text = formattedDate;
                          });
                        }
                      },
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    TextField(
                      enabled: false,
                      decoration: InputDecoration(
                          //icon of text field
                          labelText:
                              "Total Days  \n \n ${context.watch<LeaveProvider>().totalDay}",
                          labelStyle: TextStyle(
                              color: Colors.grey.shade600) //label text of field
                          ),
                    ),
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
                    SizedBox(
                      height: 60,
                      //width: double.infinity,
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Center(
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Total",
                                      style: txtProfileStyle.copyWith(
                                          fontSize: 15),
                                    ),
                                    const SizedBox(
                                      height: 3,
                                    ),
                                    Text(
                                        context
                                            .read<LeaveProvider>()
                                            .leaveModel
                                            .totalLeave
                                            .toString(),
                                        style: txtHeadline4Style.copyWith(
                                            color: Colors.black, fontSize: 17))
                                  ],
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 20),
                                child: VerticalDivider(
                                  thickness: 2,
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Available",
                                      style: txtProfileStyle.copyWith(
                                          fontSize: 15),
                                    ),
                                    const SizedBox(
                                      height: 3,
                                    ),
                                    Text(
                                        context
                                            .read<LeaveProvider>()
                                            .leaveModel
                                            .totalLeaveRemain
                                            .toString(),
                                        style: txtHeadline4Style.copyWith(
                                            color: Colors.green, fontSize: 17))
                                  ],
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 20),
                                child: VerticalDivider(
                                  thickness: 2,
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Used",
                                      style: txtProfileStyle.copyWith(
                                          fontSize: 15),
                                    ),
                                    const SizedBox(
                                      height: 3,
                                    ),
                                    Text(
                                      context
                                          .read<LeaveProvider>()
                                          .leaveModel
                                          .totalLeaveSpent
                                          .toString(),
                                      style: txtHeadline4Style.copyWith(
                                          color: Colors.red, fontSize: 17),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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
      },
    );
  }

  showLeaveHistory(BuildContext context) {
    showDialog(
      context: context,
      //barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            "Leave History",
          ),
          content: SizedBox(
            width: double.maxFinite,
            height: MediaQuery.of(context).size.height / 2.06,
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
                    labelPadding: const EdgeInsets.symmetric(horizontal: 15.0),
                    tabs: [
                      const Tab(
                        text: 'All',
                      ),
                      for (LeaveType item
                          in context.read<LeaveProvider>().leaveTypeList)
                        Tab(
                          text: item.leaveType,
                        ),
                    ],
                    controller: _tabController2,
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    dragStartBehavior: DragStartBehavior.down,
                    children: [
                      //All
                      Scrollbar(
                        //thumbVisibility: true,
                        thickness: 5,
                        radius: const Radius.circular(10),
                        child: context
                                .watch<LeaveProvider>()
                                .listOfLeaveHistory
                                .isNotEmpty
                            ? ListView(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                children: getAllLeaveList('all'),
                              )
                            : const Center(child: Text('No leave')),
                      ),
                      for (LeaveType item
                          in context.read<LeaveProvider>().leaveTypeList)
                        Scrollbar(
                          //thumbVisibility: true,
                          thickness: 5,
                          radius: const Radius.circular(10),
                          child: context
                                  .watch<LeaveProvider>()
                                  .listOfLeaveHistory
                                  .isNotEmpty
                              ? ListView(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 6),
                                  children: getAllLeaveList(item.leaveType),
                                )
                              : const Center(child: Text('No leave')),
                        ),
                    ],
                    controller: _tabController2,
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

  List<Container> getAllLeaveList(String type) {
    List<Container> allLeaveList = [];

    for (LeaveHistoryModel leaveHistoryModel
        in context.read<LeaveProvider>().listOfLeaveHistory) {
      if (type == leaveHistoryModel.leaveType || type == 'all') {
        allLeaveList.add(Container(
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
                title: Text(
                  leaveHistoryModel.reason,
                  style: txtTableStyle,
                ),
                trailing: Container(
                  height: 27,
                  width: 80,
                  decoration: BoxDecoration(
                      color: HexColor('FFEFC4'),
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                      //shape: BoxShape.rectangle,
                      shape: BoxShape.rectangle),
                  child: Center(
                      child: Text(
                    leaveHistoryModel.status,
                    style: TextStyle(color: HexColor('C29117')),
                  )),
                ),
              ),
              ListTile(
                // visualDensity: VisualDensity(horizontal: 0, vertical: 0),
                //dense: true,
                visualDensity: const VisualDensity(vertical: -4.0),
                minVerticalPadding: 0,

                title: Text(
                  DateFormat('dd MMMM yyyy')
                      .format(DateTime.parse(leaveHistoryModel.startDate)),
                  style: txtLeaveStyle,
                ),
                subtitle: Text(
                  leaveHistoryModel.leaveType,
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

    return allLeaveList;
  }
}
