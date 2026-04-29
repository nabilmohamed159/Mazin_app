import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mizan/mizan.dart';
import 'package:intl/date_symbol_data_local.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // تهيئة التنسيق المحلي للتاريخ (للعربية)
  await initializeDateFormatting('ar', null);
  
  // ضبط اتجاه التطبيق للعربية
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  runApp(const MizanApp());
}
