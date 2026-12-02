import 'package:flutter/material.dart';

class AppStyles {
  static const Color primaryColor = Color(0xFF2E4272);
  static const Color ticketRed = Color(0xFFF16A52);
  static const Color hotelBorderBlue = Color(0xFF6D85BA);
  static const Color bgColor = Color(0xFFF0F3F8);
  static const Color textColor = Color(0xFF1E1E1E);

  static const TextStyle headlineOne = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w400,
    color: textColor,
  );

  static const TextStyle headlineTwo = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w800,
    color: textColor,
  );

  static const TextStyle headlineThree = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle textStyle = TextStyle(
    fontSize: 14,
    color: textColor,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle textStyleSmall = TextStyle(
    fontSize: 12,
    color: Colors.white70,
    fontWeight: FontWeight.w400,
  );
}