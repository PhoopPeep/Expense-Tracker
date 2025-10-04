import 'package:flutter/material.dart';
import 'views/expense_home_view.dart';

/// เริ่มต้นแอปพลิเคชันและเรียก ExpenseTrackerApp
void main() {
  runApp(const ExpenseTrackerApp());
}

/// ExpenseTrackerApp - Widget หลักของแอปพลิเคชัน
/// กำหนด Theme, Title และ Home Page ของแอป
class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,        // สีหลักของแอป
        useMaterial3: true,                // ใช้ Material Design 3
        appBarTheme: const AppBarTheme(
          centerTitle: true,               // จัดตำแหน่ง title ตรงกลาง
          elevation: 0,                    // ไม่มีเงา
        ),
        cardTheme: CardThemeData(
          elevation: 4,                    // เงาของ Card
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // มุมโค้งของ Card
          ),
        ),
      ),
      home: const ExpenseHomeView(), // หน้าหลักของแอป (MVVM)
      debugShowCheckedModeBanner: false,   // ซ่อน debug banner
    );
  }
}
