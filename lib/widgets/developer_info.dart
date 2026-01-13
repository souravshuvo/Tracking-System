import 'package:flutter/material.dart';

class DeveloperInfo extends StatelessWidget {
  const DeveloperInfo({
    Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      alignment: Alignment.bottomCenter,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: const TextSpan(
              text: 'Designed & Developed By ',
              style: TextStyle(
                color: Colors.black45,
              ),
              children: <TextSpan>[
                TextSpan(
                    text: 'DX Soft',
                    spellOut: true,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                    )),
              ],
            ),
          ),
          const Text("v 1.0.16")
        ],
      ),
    );
  }
}
