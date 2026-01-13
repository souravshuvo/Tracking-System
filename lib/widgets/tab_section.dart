import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../model/task_model.dart';
import '../provider/task_provider.dart';

class TabSection extends StatefulWidget {
  const TabSection({Key key}) : super(key: key);

  @override
  _TabSectionState createState() => _TabSectionState();
}

class _TabSectionState extends State<TabSection>
    with SingleTickerProviderStateMixin {
  TabController _tabController;

  Future<void> getDataFromServer(BuildContext context) async {
    await context.read<TaskProvider>().getAllTask();
  }

  @override
  void initState() {
    getDataFromServer(context);
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      width: double.infinity,
      height: screenHeight > 400 ? 306.0 : 220.0,
      child: Card(
        elevation: 2,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                color: Colors.grey.shade200,
              ),
              child: TabBar(
                tabs: const [
                  Tab(
                    text: 'Today',
                  ),
                  Tab(
                    text: 'This Week',
                  ),
                  Tab(
                    text: 'This Month',
                  )
                ],
                controller: _tabController,
              ),
            ),
            Expanded(
              flex: 1,
              child: TabBarView(
                // physics: BouncingScrollPhysics(),
                dragStartBehavior: DragStartBehavior.down,
                children: [
                  context.watch<TaskProvider>().listOfTaskColumns.isNotEmpty
                      ? Scrollbar(
                          //thumbVisibility: true,
                          thickness: 5,
                          radius: const Radius.circular(10),
                          child: ListView(
                            children: getTodayTaskList(),
                          ),
                        )
                      : const Center(child: Text('No task ')),
                  context.watch<TaskProvider>().listOfWeeklyTasks.isNotEmpty
                      ? Scrollbar(
                          //thumbVisibility: true,
                          thickness: 5,
                          radius: const Radius.circular(10),
                          child: ListView(
                            children: getWeeklyTaskList(),
                          ),
                        )
                      : const Center(child: Text('No task ')),
                  context.watch<TaskProvider>().listOfMonthlyTasks.isNotEmpty
                      ? Scrollbar(
                          //thumbVisibility: true,
                          thickness: 5,
                          radius: const Radius.circular(10),
                          child: ListView(
                            children: getMonthlyTaskList(),
                          ),
                        )
                      : const Center(child: Text('No task ')),
                ],
                controller: _tabController,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Container> getWeeklyTaskList() {
    List<Container> taskItemList = [];
    for (TaskModel task in context.watch<TaskProvider>().listOfWeeklyTasks) {
      taskItemList.add(Container(
        width: double.infinity,
        //margin: const EdgeInsets.all(5),
        color: taskItemList.length.isEven
            ? Colors.grey.shade200
            : Colors.grey.shade100,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
          child: Row(
            children: [
              const Icon(Icons.add_chart),
              TextButton(
                  onPressed: () {
                    //print(task.primaryTaskID);
                    //showConfirmationDialog(context, task);
                  },
                  child: Text(
                    task.primaryTask,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: headerColor),
                  )),
              Container(
                height: 30,
                width: 32,
                decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                    //shape: BoxShape.rectangle,
                    shape: BoxShape.rectangle),
                child: const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 18,
                ),
              ),
              const SizedBox(
                width: 6,
              ),
              Container(
                height: 30,
                width: 32,
                decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                    //shape: BoxShape.rectangle,
                    shape: BoxShape.rectangle),
                child: Icon(
                  Icons.remove_red_eye,
                  color: Colors.grey.shade700,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ));
    }
    return taskItemList;
  }

  List<Container> getMonthlyTaskList() {
    List<Container> taskItemList = [];
    for (TaskModel task in context.watch<TaskProvider>().listOfMonthlyTasks) {
      taskItemList.add(Container(
        width: double.infinity,
        //margin: const EdgeInsets.all(5),
        color: taskItemList.length.isEven
            ? Colors.grey.shade200
            : Colors.grey.shade100,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
          child: Row(
            children: [
              const Icon(Icons.add_chart),
              TextButton(
                  onPressed: () {},
                  child: Text(
                    task.primaryTask,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: headerColor),
                  )),
              Container(
                height: 30,
                width: 32,
                decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                    //shape: BoxShape.rectangle,
                    shape: BoxShape.rectangle),
                child: const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 18,
                ),
              ),
              const SizedBox(
                width: 6,
              ),
              Container(
                height: 30,
                width: 32,
                decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                    //shape: BoxShape.rectangle,
                    shape: BoxShape.rectangle),
                child: Icon(
                  Icons.remove_red_eye,
                  color: Colors.grey.shade700,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ));
    }
    return taskItemList;
  }

  List<Container> getTodayTaskList() {
    List<Container> taskItemList = [];
    for (TaskModel task in context.watch<TaskProvider>().listOfTaskColumns) {
      taskItemList.add(Container(
        width: double.infinity,
        //margin: const EdgeInsets.all(5),
        color: taskItemList.length.isEven
            ? Colors.grey.shade100
            : Colors.grey.shade200,

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //Text(taskItemList.indexOf(context).toString()),
              Text(
                (taskItemList.length + 1).toString(),
                style: txtThinStyle.copyWith(color: Colors.black),
              ),
              Expanded(
                flex: 2,
                child: TextButton(
                    onPressed: () {
                      //print(task.primaryTaskID);
                      showConfirmationDialog(context, task);
                    },
                    child: Text(
                      task.primaryTask,
                      //textAlign: TextAlign.center,
                      maxLines: 2,
                      style: txtThinStyle.copyWith(color: Colors.black),
                    )),
              ),
              const Spacer(),
              Container(
                height: 30,
                width: 32,
                decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey,
                    ),
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                    //shape: BoxShape.rectangle,
                    shape: BoxShape.rectangle),
                child: const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 18,
                ),
              ),
              const SizedBox(
                width: 6,
              ),
              InkWell(
                onTap: () {
                  showConfirmationDialog(context, task);
                },
                child: Container(
                  height: 30,
                  width: 32,
                  decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
                      ),
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                      //shape: BoxShape.rectangle,
                      shape: BoxShape.rectangle),
                  child: Icon(
                    Icons.remove_red_eye,
                    color: Colors.grey.shade700,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ));
    }
    return taskItemList;
  }

  showConfirmationDialog(BuildContext context, TaskModel task) {
    showDialog(
      context: context,
      //barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, StateSetter setState) {
          return AlertDialog(
            title: Container(
              height: 40,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                color: Theme.of(context).primaryColor,
              ),
              child: Center(
                child: Text(
                  task.primaryTask,
                  style: txtThinStyle,
                ),
              ),
            ),
            content: SingleChildScrollView(
              child: Column(children: getSubTaskList(setState, task)),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 12),
                width: double.infinity,
                color: Theme.of(context).primaryColor,
                height: 35,
                child: ElevatedButton(
                  child: const Text('CLOSE'),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          );
        });
      },
    );
  }

  List<Container> getSubTaskList(StateSetter setState, TaskModel taskModel) {
    List<Container> taskItemList = [];
    for (SubTasks subTask in taskModel.subTasks) {
      taskItemList.add(Container(
        padding: const EdgeInsets.only(left: 5),
        color: taskItemList.length.isEven
            ? Colors.grey.shade200
            : Colors.grey.shade100,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text((taskItemList.length + 1).toString() + '.'),
            Expanded(
              child: Text(
                subTask.subTask.toString(),
                maxLines: 3,
                style: const TextStyle(overflow: TextOverflow.ellipsis,fontSize: 14),
              ),
            ),
            const SizedBox(
              width: 3,
            ),
            (subTask.optionType == 0)
                ? Checkbox(
                    checkColor: Colors.white,
                    activeColor: Colors.green,
                    value: subTask.checked_value,
                    onChanged: null,
                  )
                : (subTask.optionType == 1)
                    ? SizedBox(
                        width: 95,
                        height: 30,
                        child: TextFormField(
                          enabled: false,
                          decoration: const InputDecoration(
                              border: UnderlineInputBorder(),
                              //labelText: 'Answer',
                              contentPadding: EdgeInsets.all(5),
                              hintText: 'Submit review',
                              labelStyle: TextStyle(fontSize: 18),
                              hintStyle: TextStyle(fontSize: 15),
                              isCollapsed: true,
                              isDense: true),
                          controller: subTask.input_field_controller,
                        ),
                      )
                    : getMultipleOption(setState, subTask.options, subTask),
          ],
        ),
      ));
    }
    return taskItemList;
  }

  DropdownButton getMultipleOption(
    StateSetter setState,
    List<Options> options,
    SubTasks subTasks,
  ) {
    List<String> dropDownItems = [];
    dropDownItems.add('Select');
    for (Options option in options) {
      dropDownItems.add(option.name);
    }

    return DropdownButton<String>(
      value: subTasks.dropdown_value,
      onChanged: null,
      // onChanged: (String value) {
      //   setState(() {
      //     subTasks.dropdown_value = value;
      //     context
      //         .read<TaskProvider>()
      //         .completeTask(subTasks, subTasks.dropdown_value);
      //   });
      // },
      items: dropDownItems.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }
}
