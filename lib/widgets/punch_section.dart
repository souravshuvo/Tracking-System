import 'dart:async';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/camera_helper/camera.dart';
import 'package:tracking_system/helper/UserData.dart';
import 'package:intl/intl.dart';
import 'package:tracking_system/helper/toaster.dart';
import 'package:tracking_system/pages/take_picture_screen.dart';
import 'package:tracking_system/provider/location_provider.dart';
import '../constants.dart';
import '../provider/attendence_provider.dart';

class PunchSection extends StatefulWidget {
  const PunchSection({Key key}) : super(key: key);

  @override
  State<PunchSection> createState() => _PunchSectionState();
}

class _PunchSectionState extends State<PunchSection> {
  File photoFile;
  AttendanceProvider attendanceProvider;
  bool isPunching = false;
  Timer _timer;
  String formattedTime = DateFormat.jm().format(DateTime.now());
  Future<void> getDataFromServer(BuildContext context) async {
    await context.read<AttendanceProvider>().getTodayAttendance();
    if (context.read<LocationProvider>().userAddress.isEmpty) {
      await context.read<LocationProvider>().getUserLocation();
    }
  }

  void _update() {
    setState(() {
      formattedTime = DateFormat.jm().format(DateTime.now());
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    getDataFromServer(context);
    _timer =
        Timer.periodic(const Duration(milliseconds: 500), (timer) => _update());
    super.initState();
  }

  @override
  void dispose() {
    _timer.cancel();

    super.dispose();
  }

  void showPunchOutConfirmationDialog(BuildContext context) async {
    // Create AlertDialog
    AlertDialog alert = AlertDialog(
      title: const Text('Punch out'),
      alignment: Alignment.center,
      actionsAlignment: MainAxisAlignment.spaceBetween,
      content: const SingleChildScrollView(
          child: Text('Are you sure to punch out?')),
      actions: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          child: ElevatedButton(
            child: const Text("No"),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          child: ElevatedButton(
            child: const Text("confirm"),
            onPressed: () async {
              Navigator.of(context).pop();
              await context.read<LocationProvider>().getUserLocation();
              if (context.read<LocationProvider>().userLocation == null) {
                Toaster.error('UserLocation not found');
                return;
              }
              CameraDescription camera =
                  await MyCamera().getCamera(CameraLensDirection.front);
              if (camera == null) {
                Toaster.error('Camera not found');
                return;
              }
              bool status = await Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => TakePictureScreen(
                          onCapture: (file) async {
                            photoFile = File(
                              file.path,
                            );
                          },
                          camera: camera,
                        )),
              );
              if ((status != null && status) ||
                  TakePictureScreen.cameraProblem) {
                await context.read<AttendanceProvider>().attemptPunchIn(
                    context,
                    context.read<LocationProvider>().userAddress,
                    context.read<LocationProvider>().userLocation,
                    photoFile);
              } else {
                Toaster.error('Unable to Read GPS Location Data');
                return;
              }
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

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          formattedTime,
          style: txtBigStyle,
        ),
        Text(
          DateFormat('EEEE, MMMM dd, yyyy').format(DateTime.now()),
          style: txtDateStyle,
        ),
        const SizedBox(
          height: 10,
        ),
        context.read<LocationProvider>().isLoading
            ? const CircularProgressIndicator()
            : (UserData.lastPunchedStatus == 'IN')
                ? ElevatedButton(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.touch_app_outlined,
                          size: 40,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text('PUNCH OUT')
                      ],
                    ),
                    onPressed: () {
                      showPunchOutConfirmationDialog(context);
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 3,
                      fixedSize: const Size(200, 200),
                      shape: const CircleBorder(),
                      primary: Colors.red,
                      side: const BorderSide(
                        color: Colors.white,
                        width: 10.0,
                      ),
                    ),
                  )
                : ElevatedButton(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.touch_app_outlined,
                          size: 40,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text('PUNCH IN')
                      ],
                    ),
                    onPressed: () async {
                      await context.read<LocationProvider>().getUserLocation();
                      if (context.read<LocationProvider>().userLocation ==
                          null) {
                        return;
                      }
                      CameraDescription camera =
                          await MyCamera().getCamera(CameraLensDirection.front);
                      bool status = await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => TakePictureScreen(
                                  onCapture: (file) async {
                                    photoFile = File(
                                      file.path,
                                    );
                                  },
                                  camera: camera,
                                )),
                      );
                      // await _getUserImage();
                      // if (status != null && status) {
                      //   if (photoFile != null) {

                      if ((status != null && status) ||
                          TakePictureScreen.cameraProblem) {
                        await context.read<AttendanceProvider>().attemptPunchIn(
                            context,
                            context.read<LocationProvider>().userAddress,
                            context.read<LocationProvider>().userLocation,
                            photoFile);
                      }
                      // }
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 3,
                      fixedSize: const Size(200, 200),
                      shape: const CircleBorder(),
                      side: const BorderSide(
                        color: Colors.white,
                        width: 10.0,
                      ),
                    ),
                  ),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(
              Icons.location_on,
              color: Colors.grey.shade700,
              size: 25,
            ),
            Flexible(
              child: Text(
                context.watch<LocationProvider>().userAddress.isNotEmpty
                    ? context
                        .watch<LocationProvider>()
                        .userAddress
                        .first
                        .addressLine
                    : "Location: Not available",
                softWrap: true,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.black, overflow: TextOverflow.visible),
              ),
            )
          ],
        ),
        const SizedBox(
          height: 8,
        ),
        Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              //mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Icon(
                        Icons.lock_clock,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      context
                              .watch<AttendanceProvider>()
                              .listOfPunchColumns
                              .isNotEmpty
                          ? Text(
                              context
                                  .watch<AttendanceProvider>()
                                  .listOfPunchColumns
                                  .last
                                  .punchedIn,
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold),
                            )
                          : const Text('--'),
                      const SizedBox(
                        height: 3,
                      ),
                      Text('Punch In',
                          style: TextStyle(color: Colors.grey.shade700))
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Icon(Icons.punch_clock_outlined,
                          color: Theme.of(context).primaryColor),
                      const SizedBox(
                        height: 3,
                      ),
                      context
                              .watch<AttendanceProvider>()
                              .listOfPunchColumns
                              .isNotEmpty
                          ? Text(
                              context
                                  .watch<AttendanceProvider>()
                                  .listOfPunchColumns
                                  .last
                                  .punchedOut,
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold))
                          : const Text('--'),
                      const SizedBox(
                        height: 3,
                      ),
                      Text('Punch Out',
                          style: TextStyle(color: Colors.grey.shade700))
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      Icon(Icons.lock_clock_outlined,
                          color: Theme.of(context).primaryColor),
                      const SizedBox(
                        height: 3,
                      ),
                      context
                              .watch<AttendanceProvider>()
                              .listOfPunchColumns
                              .isNotEmpty
                          ? Text(
                              context
                                  .watch<AttendanceProvider>()
                                  .listOfPunchColumns
                                  .last
                                  .duration
                                  .toString(),
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold))
                          : const Text('--'),
                      const SizedBox(
                        height: 3,
                      ),
                      Text('Working Hour',
                          style: TextStyle(color: Colors.grey.shade700))
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
