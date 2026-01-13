import 'package:flutter/material.dart';
import 'package:tracking_system/utility/hex_color.dart';

//text

const String rightTimeText = 'Success!';
const String lateText = '"Time Over!"';
const String farText = 'Location Far!';
const String holidayText = 'Holiday!';
const String waitText = 'Wait!';
const String punchStateText = 'Punch State!';
const String multiVisitText = 'Multi Visit!';

//imagePath

const String rightTimeImagePath = 'assets/image/popup.png';
const String lateTimeImagePath = 'assets/image/timesup.png';
const String farImagePath = 'assets/image/farLocation.png';
const String holidayImagePath = 'assets/image/holiday.png';

const String createOrderImg = 'assets/image/createOrder.png';
const String trackOrderImg = 'assets/image/trackOrder.png';
const String orderHistoryImg = 'assets/image/orderHistory.png';

final Color rightColor = HexColor('2E7D32');
final Color lateColor = HexColor('D32F2F');
final Color farColor = HexColor('FF9800');

const Color txtColor = Colors.black87;
const Color headerColor = Colors.redAccent;

final txtHeadlineStyle = TextStyle(
  fontSize: 20,
  letterSpacing: 1,
  fontWeight: FontWeight.bold,
  color: HexColor("5C5C5C"),
);

final txtHeadline2Style = TextStyle(
  fontSize: 18,
  letterSpacing: 1,
  //fontWeight: FontWeight.bold,
  color: HexColor("5C5C5C"),
);

const txtHeadline3Style = TextStyle(
  fontSize: 18,
  letterSpacing: 0.2,
  //fontWeight: FontWeight.bold,
  color: Colors.white,
);

const txtThinStyle = TextStyle(
  fontSize: 14,
  letterSpacing: 0.2,
  overflow: TextOverflow.visible,
  color: Colors.white,
);
final txtBigStyle = TextStyle(
  fontSize: 22,
  fontWeight: FontWeight.bold,
  color: Colors.grey.shade700,
);

final txtOrderSlipStyle = TextStyle(
  fontSize: 16,
  letterSpacing: 0.2,
  overflow: TextOverflow.ellipsis,
  //fontWeight: FontWeight.bold,
  color: Colors.grey.shade700,
);

final txtProfileStyle = TextStyle(
  color: Colors.grey.shade700,
  fontSize: 18,
//letterSpacing: 0.5,
);

final txtProfileHeaderStyle = TextStyle(
  fontSize: 19,
  letterSpacing: 0.1,
  fontWeight: FontWeight.w500,
  color: Colors.grey.shade700,
);

final popUpHeader = TextStyle(
    fontSize: 24,
    //letterSpacing: 1.2,
    fontWeight: FontWeight.bold,
    color: HexColor('FF9800'));

const txtDateStyle = TextStyle(
  fontSize: 18,
  letterSpacing: 0.4,
  //fontWeight: FontWeight.bold,
  color: Colors.black54,
);

final txtLeaveTypeStyle = TextStyle(
  fontSize: 16,
  letterSpacing: 0.1,
  fontWeight: FontWeight.w600,
  color: HexColor('154F9B'),
);
const txtLeaveStyle = TextStyle(
  fontSize: 14,
  letterSpacing: 0.1,
  //fontWeight: FontWeight.w600,
  //color: HexColor('154F9B'),
);

const txtNoticeStyle = TextStyle(
    fontSize: 18, color: Colors.black87, overflow: TextOverflow.ellipsis);

const txtTableStyle = TextStyle(
  overflow: TextOverflow.clip,
  letterSpacing: 0,
  fontSize: 14,
  color: Colors.grey,
);

const txtTableResultStyle =
    TextStyle(fontSize: 16, color: Colors.black54, fontWeight: FontWeight.bold);

const txtHeadline4Style =
    TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.black87);
