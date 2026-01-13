import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/model/late_approve_model.dart';
import 'package:tracking_system/model/late_model.dart';

import '../constants.dart';
import '../provider/leave_provider.dart';
import '../utility/hex_color.dart';

class Hrs extends StatefulWidget {
  static const String routeName = '/hrs';

  @override
  State<Hrs> createState() => _HrsState();
}

class _HrsState extends State<Hrs> with TickerProviderStateMixin {
  final _keyForm = GlobalKey<FormState>();
  TextEditingController reasonInput = TextEditingController();
  TabController _tabController;

  @override
  void dispose() {
    // TODO: implement dispose
    reasonInput.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> getDataFromServer(BuildContext context) async {
    await context.read<LeaveProvider>().getLateHistory();
    await context.read<LeaveProvider>().getLateApprove();
  }

  @override
  void initState() {
    // TODO: implement initState
    getDataFromServer(context);
    _tabController = TabController(vsync: this, length: 2);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Late Management',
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
                        showLateHistory(context);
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
                  context.watch<LeaveProvider>().listOfLateApprove.isNotEmpty
                      ? const Text(
                          'Late Request',
                          style: TextStyle(fontSize: 18),
                        )
                      : Container(),
                  for (LateApproveModel lateApprove
                      in context.read<LeaveProvider>().listOfLateApprove)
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
                                lateApprove.name,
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
                                  lateApprove.type,
                                  style: TextStyle(color: HexColor('C29117')),
                                )),
                              ),
                              InkWell(
                                onTap: () async {
                                  await context
                                      .read<LeaveProvider>()
                                      .lateCancel(lateApprove.id);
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
                              Text(
                                lateApprove.date,
                                //style: txtLeaveStyle,
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                  child: Text(
                                lateApprove.reason,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 5,
                                style: const TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w500),
                              )),
                              InkWell(
                                onTap: () async {
                                  await context
                                      .read<LeaveProvider>()
                                      .lateApprove(lateApprove.id);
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
            applyForLate(context);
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

  showLateHistory(BuildContext context) {
    showDialog(
      context: context,
      //barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            "Late History",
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
                                .listOfLateHistory
                                .isNotEmpty
                            ? ListView(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                children: getAllLateList('Pending'),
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
                                .listOfLateHistory
                                .isNotEmpty
                            ? ListView(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                children: getAllLateList('all'),
                              )
                            : const Center(child: Text('No leave')),
                      ),
                      // for (LateModel late
                      // in context.read<LeaveProvider>().listOfLateHistory)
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

  List<Container> getAllLateList(String type) {
    List<Container> allLateList = [];
    for (LateModel late in context.read<LeaveProvider>().listOfLateHistory) {
      if (late.status == 'Pending' || type == 'all') {
        allLateList.add(Container(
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
                title: Text(late.reason
                    //style: txtTableStyle,
                    ),
                trailing: Container(
                  height: 27,
                  width: 80,
                  decoration: BoxDecoration(
                      color: late.status == "Approved"
                          ? Colors.green
                          : late.status == "Pending"
                              ? Colors.yellow.shade800
                              : Colors.red,
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                      //shape: BoxShape.rectangle,
                      shape: BoxShape.rectangle),
                  child: Center(
                      child: Text(
                    late.status,
                    style: TextStyle(color: Colors.red.shade50),
                  )),
                ),
              ),
              ListTile(
                // visualDensity: VisualDensity(horizontal: 0, vertical: 0),
                //dense: true,
                visualDensity: const VisualDensity(vertical: -4.0),
                minVerticalPadding: 0,

                title: Text(late.date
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

    return allLateList;
  }

  applyForLate(BuildContext context) {
    showDialog(
      context: context,
      //barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          //actionsPadding: EdgeInsets.only(top: 0),
          contentPadding: const EdgeInsets.fromLTRB(24.0, 20.0, 24.0, 12.0),
          title: const Text(
            "Give Reason for late",
          ),
          content: Form(
            key: _keyForm,
            child: TextFormField(
              controller: reasonInput,
              maxLines: null,
              validator: (text) {
                if (!(text.length > 3)) {
                  return "Please give reason";
                }
                return null;
              },
              decoration: InputDecoration(
                hintText: 'Reason',
                contentPadding: const EdgeInsets.symmetric(
                    vertical: 35.0, horizontal: 10.0),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(2.0)),
              ),
            ),
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 14),
                  height: 40,
                  child: ElevatedButton(
                    child: const Text("Cancel"),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                Container(
                  //width: double.infinity,
                  height: 40,
                  padding: const EdgeInsets.only(right: 14),
                  child: ElevatedButton(
                    child: const Text('CONFIRM'),
                    onPressed: () async {
                      if (_keyForm.currentState.validate()) {
                        await context
                            .read<LeaveProvider>()
                            .applyForLate(context, reasonInput.text);
                        reasonInput.clear();
                        Navigator.pop(context);
                      }
                    },
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }
}
