import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tracking_system/provider/internet_provider.dart';

class FFT extends StatefulWidget {
  final Widget child;
  const FFT({Key key, @required this.child}) : super(key: key);

  @override
  State<FFT> createState() => FFTState();
}

class FFTState extends State<FFT> {
  @override
  void initState() {
    super.initState();
    context.read<InternetProvider>().init(this);
  }

  @override
  Widget build(BuildContext context) {
    return !context.watch<InternetProvider>().isDeviceConnected
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset("assets/image/no_internet.png"),
                ),
                Text(
                  'No internet',
                  style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 30,
                      fontWeight: FontWeight.bold),
                )
              ],
            ),
          )
        : widget.child;
  }
}
