import 'package:flutter/material.dart';

class SqureRoundLogo extends StatelessWidget {
  const SqureRoundLogo({
    Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150.0,
      width: 150.0,
      color: Colors.transparent,
      child: Container(
          decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.1),
                  spreadRadius: 8,
                  blurRadius: 10,
                ),
              ],
              border: Border.all(
                color: Theme.of(context).primaryColor,
                width: 3.0,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(25.0))),
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: Center(
              child: Image.asset("assets/image/company.png"),
            ),
          )),
    );
  }
}
