import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/widgets/fft_widget.dart';
import 'package:tracking_system/widgets/refresh.dart';
import '../model/task_model.dart';
import '../provider/task_provider.dart';

class TaskTodayPage extends StatefulWidget {
  static const String routeName = '/taskTodayPage';

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<TaskTodayPage> {
  @override
  void initState() {
    // TODO: implement initState
    getDataFromServer(context);
    super.initState();
  }

  Future<void> getDataFromServer(BuildContext context) async {
    await context.read<TaskProvider>().getAllTask();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FFT(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text(
            "Today's Task",
          ),
        ),
        body: PullRefresh(
          onRefresh: (refreshController) async {
            await context.read<TaskProvider>().getAllTask();
            if (context.read<TaskProvider>().statusCode == 200) {
              refreshController.refreshCompleted();
            } else {
              refreshController.refreshFailed();
            }
          },
          child: context.read<TaskProvider>().listOfTaskColumns.isNotEmpty
              ? SingleChildScrollView(
                  child: Column(children: [
                    Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 8),
                        child: ExpansionPanelList(
                          expandedHeaderPadding: const EdgeInsets.all(5),
                          elevation: 2,
                          children: getTaskList(context),
                          dividerColor: Colors.grey,
                          expansionCallback: (panelIndex, isExpanded) {
                            setState(() {
                              context
                                  .read<TaskProvider>()
                                  .listOfTaskColumns[panelIndex]
                                  .is_expanded = !isExpanded;
                            });
                          },
                        )),
                  ]),
                )
              : const Center(child: Text('No Task Today')),
        ),
      ),
    );
  }

  List<ExpansionPanel> getTaskList(BuildContext context) {
    List<ExpansionPanel> taskItemList = [];
    for (TaskModel task in context.read<TaskProvider>().listOfTaskColumns) {
      taskItemList.add(ExpansionPanel(
        canTapOnHeader: true,
        backgroundColor: Colors.grey.shade300,
        headerBuilder: (context, isExpanded) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: ListTile(
              title: Text(
                task.primaryTask,
                style: const TextStyle(color: Colors.black, fontSize: 16),
              ),
            ),
          );
        },
        body: Container(
            color: Colors.grey.shade100,
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Column(children: getSubTaskList(task))),
        isExpanded: task.is_expanded,
      ));
    }
    return taskItemList;
  }

  List<Row> getSubTaskList(TaskModel taskModel) {
    List<Row> taskItemList = [];
    for (SubTasks subTask in taskModel.subTasks) {
      taskItemList.add(Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 220,
            height: 40,
            margin: const EdgeInsets.only(left: 15),
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              (taskItemList.length + 1).toString() +
                  '.' +
                  subTask.subTask.toString(),
              style: const TextStyle(fontSize: 16),
            ),
          ),
          (subTask.optionType == 0)
              ? Checkbox(
                  checkColor: Colors.white,
                  activeColor: Colors.green,
                  value: subTask.checked_value,
                  onChanged: (a) {
                    setState(() {
                      subTask.checked_value = a;
                    });
                    if (subTask.checked_value) {
                      context.read<TaskProvider>().completeTask(subTask, 2);
                    }
                  },
                )
              : (subTask.optionType == 1)
                  ? SizedBox(
                      width: 125,
                      height: 32,
                      child: TextFormField(
                        decoration: const InputDecoration(
                          //border: InputBorder.none,
                          border: UnderlineInputBorder(),
                          //labelText: 'Answer',
                          contentPadding: EdgeInsets.all(5),

                          hintText: 'Give Answer',
                          labelStyle: TextStyle(fontSize: 18),
                          hintStyle: TextStyle(fontSize: 15),
                        ),
                        //on
                        controller: subTask.input_field_controller,
                        onFieldSubmitted: (String value) {
                          context.read<TaskProvider>().completeTask(
                              subTask, subTask.input_field_controller.text);
                        },
                      ),
                    )
                  : getMultipleOption(context, subTask.options, subTask),
        ],
      ));
    }
    return taskItemList;
  }

  DropdownButton getMultipleOption(
    BuildContext context,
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
      onChanged: (String value) {
        setState(() {
          subTasks.dropdown_value = value;
          context
              .read<TaskProvider>()
              .completeTask(subTasks, subTasks.dropdown_value);
        });
      },
      items: dropDownItems.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
    );
  }
}
