import 'package:flutter/material.dart';
import 'package:tracking_system/constants.dart';

import '../Themes/customColors.dart';

Widget headLine(BuildContext context, IconData icon, String headerName) {
  return Container(
    padding: const EdgeInsets.all(12),
    color: CustomColor.headerColor,
    child: Row(
      children: [
        const SizedBox(
          width: 10,
        ),
        Icon(icon, color: Theme.of(context).primaryColor),
        const SizedBox(
          width: 10,
        ),
        Text(
          headerName,
          style: txtThinStyle.copyWith(color: Colors.black),
        ),
      ],
    ),
  );
}
