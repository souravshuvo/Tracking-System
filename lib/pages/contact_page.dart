import 'package:flutter/material.dart';

import '../widgets/developer_info.dart';

class ContactPage extends StatefulWidget {
  static const String routeName = '/contactPage';

  @override
  _ContactPage createState() => _ContactPage();
}

class _ContactPage extends State<ContactPage> {
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text(
          'App Info',
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(children: [
            Container(
              padding: const EdgeInsets.all(10),
              margin: const EdgeInsets.fromLTRB(50, 20, 50, 5),
              width: 400,
              height: 180,
              decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  border: Border.all(
                    color: Colors.indigo.shade300,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(20))),
              child: Column(children: const [
                Icon(Icons.email, size: 50, color: Colors.white),
                Text(
                  "Mail us",
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Speak to our friendly team.",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "dxsoft@gmail.com",
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
              ]),
            ),
            const SizedBox(
              height: 5,
            ),
            Container(
              padding: const EdgeInsets.all(10),
              margin: const EdgeInsets.fromLTRB(50, 5, 50, 5),
              width: 400,
              height: 200,
              decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  border: Border.all(
                    color: Colors.indigo.shade300,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(20))),
              child: Column(children: const [
                Icon(Icons.location_on, size: 50, color: Colors.white),
                Text(
                  "Visit us",
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Visit our office HQ.",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "House No. 7, Road No. 54/A,\nGulshan-2, Dhaka, Bangladesh",
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
              ]),
            ),
            const SizedBox(
              height: 5,
            ),
            Container(
              padding: const EdgeInsets.all(10),
              margin: const EdgeInsets.fromLTRB(50, 5, 50, 5),
              width: 400,
              height: 180,
              decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  border: Border.all(
                    color: Colors.indigo.shade300,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(20))),
              child: Column(children: const [
                Icon(Icons.call, size: 50, color: Colors.white),
                Text(
                  "Call us",
                  style: TextStyle(fontSize: 25, color: Colors.white),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Sat-Thu from 9am to 6:30pm",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "+8801322877280",
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
              ]),
            ),
          ]),
        ),
      ),
      persistentFooterButtons: const [
        DeveloperInfo(),
      ],
    );
  }
}
