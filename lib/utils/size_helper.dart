import 'package:flutter/material.dart';

class SizeHelper {
  static double width(BuildContext context) => MediaQuery.of(context).size.width;
  static double height(BuildContext context) => MediaQuery.of(context).size.height;
  
  static double w(BuildContext context, {double percent = 0.05}) => width(context) * percent;
  static double h(BuildContext context, {double percent = 0.02}) => height(context) * percent;
  
  static double responsivePadding(BuildContext context) => width(context) * 0.06;
  static bool isSmallScreen(BuildContext context) => width(context) < 360;
}