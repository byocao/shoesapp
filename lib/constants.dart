import 'package:flutter/material.dart';

class Constants {
  static const regularHeading = TextStyle(
    fontSize: 18.0,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );

  static const boldHeading = TextStyle(
    fontSize: 22.0,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );

  static const regularDarkText = TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );
}

/// "1290000" as "1.290.000 đ"; anything that is not a number is shown as it is.
String vnd(Object? price) {
  final number = num.tryParse('$price');
  if (number == null) return '$price đ';
  final digits = number.round().toString();
  return '${digits.replaceAllMapped(RegExp(r'\B(?=(\d{3})+$)'), (_) => '.')} đ';
}
