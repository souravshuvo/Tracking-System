import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/model/notice_model.dart';
import 'package:tracking_system/provider/notice_provider.dart';

import '../constants.dart';
import '../widgets/headline_section.dart';

class NoticeSection extends StatefulWidget {
  @override
  State<NoticeSection> createState() => _NoticeSectionState();
}

class _NoticeSectionState extends State<NoticeSection> {
  //NoticeProvider noticeProvider;
  //bool isInit = true;

  // @override
  // void didChangeDependencies() {
  //   // TODO: implement didChangeDependencies
  //   if (isInit) {
  //     noticeProvider = Provider.of<NoticeProvider>(context);
  //     isInit = false;
  //   }
  //   super.didChangeDependencies();
  // }

  Future<void> getDataFromServer() async {
    await context.read<NoticeProvider>().getAllNotice();
  }

  @override
  void initState() {
    // TODO: implement initState
    getDataFromServer();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: SizedBox(
        height: 175,
        // width: double.infinity,
        child: Column(
          children: [
            headLine(context, Icons.warning_amber,
                "Notice Board (${context.watch<NoticeProvider>().listOfNotice.length})"),
            Flexible(
              // wrap in Expanded
              child: Scrollbar(
                //thumbVisibility: true,
                thickness: 7,
                radius: const Radius.circular(10),
                child: ListView(
                  children: getNoticeList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Container> getNoticeList() {
    List<Container> noticeList = [];
    for (NoticeModel notice in context.watch<NoticeProvider>().listOfNotice) {
      noticeList.add(Container(
        // margin: const EdgeInsets.all(5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.grey), // red as border color
          ),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          minLeadingWidth: 5,
          dense: true,
          subtitle: Text(
            notice.description,
            style: const TextStyle(overflow: TextOverflow.ellipsis),
          ),
          leading: notice.priority == "emergency"
              ? const Icon(Icons.warning_amber_outlined, color: Colors.red)
              : Icon(Icons.warning_amber_outlined,
                  color: Colors.yellow.shade700),
          title: Text(notice.title),
          trailing: TextButton(
            onPressed: () {
              showConfirmationDialog(context, notice);
            },
            child: InkWell(
              onTap: () {
                showConfirmationDialog(context, notice);
              },
              child: const Text(
                "View",
                style: TextStyle(letterSpacing: 0.3),
              ),
            ),
          ),
        ),
      ));
    }
    return noticeList;
  }

  void showConfirmationDialog(BuildContext context, NoticeModel notice) {
    // Create button

    // Create AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text(notice.title),
      content: SingleChildScrollView(child: Text(notice.description)),
      actions: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          width: double.infinity,
          height: 40,
          child: ElevatedButton(
            child: const Text('CLOSE'),
            onPressed: () => Navigator.pop(context),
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
