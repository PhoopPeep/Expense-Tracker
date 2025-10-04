import 'package:flutter/material.dart';

/// ExpenseCategory - หมวดหมู่ของรายจ่าย 5 หมวดหมู่
enum ExpenseCategory {
  food,           // อาหารและเครื่องดื่ม
  transport,      // การเดินทาง
  entertainment,  // ความบันเทิง
  shopping,       // การช้อปปิ้ง
  others,         // อื่นๆ
}

/// Expense - Model สำหรับรายจ่าย
/// เก็บข้อมูลรายจ่ายแต่ละรายการ
class Expense {
  final String id;                    // รหัสรายจ่าย
  final String title;                 // ชื่อรายการ
  final double amount;                // จำนวนเงิน
  final ExpenseCategory category;     // หมวดหมู่
  final DateTime date;                // วันที่
  final String? description;          // คำอธิบาย (ไม่บังคับ)

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.description,
  });

  /// สร้าง Expense จาก JSON
  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      category: ExpenseCategory.values.firstWhere(
        (e) => e.toString() == 'ExpenseCategory.${json['category']}',
        orElse: () => ExpenseCategory.others,
      ),
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String?,
    );
  }

  /// แปลง Expense เป็น JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category.toString().split('.').last,
      'date': date.toIso8601String(),
      'description': description,
    };
  }

  /// สร้างสำเนาของ Expense โดยแก้ไขบางฟิลด์
  Expense copyWith({
    String? id,
    String? title,
    double? amount,
    ExpenseCategory? category,
    DateTime? date,
    String? description,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
      description: description ?? this.description,
    );
  }

  /// เปรียบเทียบ Expense
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Expense &&
        other.id == id &&
        other.title == title &&
        other.amount == amount &&
        other.category == category &&
        other.date == date &&
        other.description == description;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        amount.hashCode ^
        category.hashCode ^
        date.hashCode ^
        description.hashCode;
  }

  @override
  String toString() {
    return 'Expense(id: $id, title: $title, amount: $amount, category: $category, date: $date, description: $description)';
  }

  /// สีของหมวดหมู่สำหรับแสดงผล
  /// แต่ละหมวดหมู่มีสีประจำ
  Color get categoryColor {
    switch (category) {
      case ExpenseCategory.food:
        return Colors.orange;      // สีส้มสำหรับอาหาร
      case ExpenseCategory.transport:
        return Colors.blue;        // สีน้ำเงินสำหรับการเดินทาง
      case ExpenseCategory.entertainment:
        return Colors.purple;      // สีม่วงสำหรับความบันเทิง
      case ExpenseCategory.shopping:
        return Colors.pink;        // สีชมพูสำหรับการช้อปปิ้ง
      case ExpenseCategory.others:
        return Colors.grey;        // สีเทาสำหรับอื่นๆ
    }
  }

  /// ชื่อหมวดหมู่เป็นภาษาอังกฤษ
  /// ใช้สำหรับแสดงผลใน UI
  String get categoryName {
    switch (category) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.transport:
        return 'Transport';
      case ExpenseCategory.entertainment:
        return 'Entertainment';
      case ExpenseCategory.shopping:
        return 'Shopping';
      case ExpenseCategory.others:
        return 'Others';
    }
  }

  /// ไอคอนของหมวดหมู่สำหรับแสดงผล
  /// แต่ละหมวดหมู่มีไอคอนประจำ
  IconData get categoryIcon {
    switch (category) {
      case ExpenseCategory.food:
        return Icons.restaurant;        // ไอคอนร้านอาหาร
      case ExpenseCategory.transport:
        return Icons.directions_car;    // ไอคอนรถยนต์
      case ExpenseCategory.entertainment:
        return Icons.movie;             // ไอคอนภาพยนตร์
      case ExpenseCategory.shopping:
        return Icons.shopping_bag;      // ไอคอนถุงช้อปปิ้ง
      case ExpenseCategory.others:
        return Icons.category;          // ไอคอนหมวดหมู่
    }
  }
}

/// Income - Model สำหรับรายรับ
/// เก็บข้อมูลรายรับแต่ละรายการ
class Income {
  final String id;                    // รหัสรายรับ
  final String title;                 // ชื่อรายการ
  final double amount;                // จำนวนเงิน
  final DateTime date;                // วันที่
  final String? description;          // คำอธิบาย (ไม่บังคับ)

  Income({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    this.description,
  });

  /// สร้าง Income จาก JSON
  factory Income.fromJson(Map<String, dynamic> json) {
    return Income(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String?,
    );
  }

  /// แปลง Income เป็น JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'description': description,
    };
  }

  /// สร้างสำเนาของ Income โดยแก้ไขบางฟิลด์
  Income copyWith({
    String? id,
    String? title,
    double? amount,
    DateTime? date,
    String? description,
  }) {
    return Income(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      description: description ?? this.description,
    );
  }

  /// เปรียบเทียบ Income
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Income &&
        other.id == id &&
        other.title == title &&
        other.amount == amount &&
        other.date == date &&
        other.description == description;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        amount.hashCode ^
        date.hashCode ^
        description.hashCode;
  }

  @override
  String toString() {
    return 'Income(id: $id, title: $title, amount: $amount, date: $date, description: $description)';
  }
}

/// DailySummary - Model สำหรับสรุปรายรับรายจ่ายรายวัน
/// เก็บข้อมูลสรุปของแต่ละวัน
class DailySummary {
  final DateTime date;                // วันที่
  final double totalIncome;          // ยอดรวมรายรับ
  final double totalExpense;         // ยอดรวมรายจ่าย
  final double balance;              // ยอดคงเหลือ (คำนวณอัตโนมัติ)

  DailySummary({
    required this.date,
    required this.totalIncome,
    required this.totalExpense,
  }) : balance = totalIncome - totalExpense; // คำนวณยอดคงเหลือ

  /// สร้าง DailySummary จาก JSON
  factory DailySummary.fromJson(Map<String, dynamic> json) {
    return DailySummary(
      date: DateTime.parse(json['date'] as String),
      totalIncome: (json['totalIncome'] as num).toDouble(),
      totalExpense: (json['totalExpense'] as num).toDouble(),
    );
  }

  /// แปลง DailySummary เป็น JSON
  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'totalIncome': totalIncome,
      'totalExpense': totalExpense,
      'balance': balance,
    };
  }

  /// สร้างสำเนาของ DailySummary โดยแก้ไขบางฟิลด์
  DailySummary copyWith({
    DateTime? date,
    double? totalIncome,
    double? totalExpense,
  }) {
    return DailySummary(
      date: date ?? this.date,
      totalIncome: totalIncome ?? this.totalIncome,
      totalExpense: totalExpense ?? this.totalExpense,
    );
  }

  /// เปรียบเทียบ DailySummary
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DailySummary &&
        other.date == date &&
        other.totalIncome == totalIncome &&
        other.totalExpense == totalExpense;
  }

  @override
  int get hashCode {
    return date.hashCode ^ totalIncome.hashCode ^ totalExpense.hashCode;
  }

  @override
  String toString() {
    return 'DailySummary(date: $date, totalIncome: $totalIncome, totalExpense: $totalExpense, balance: $balance)';
  }

  /// วันที่ในรูปแบบ DD/MM
  /// ใช้สำหรับแสดงผลในกราฟ
  String get formattedDate {
    return '${date.day}/${date.month}';
  }

  /// ชื่อวันในสัปดาห์
  /// ใช้สำหรับแสดงผลในกราฟ
  String get dayName {
    switch (date.weekday) {
      case 1:
        return 'Mon';    // จันทร์
      case 2:
        return 'Tue';    // อังคาร
      case 3:
        return 'Wed';    // พุธ
      case 4:
        return 'Thu';    // พฤหัสบดี
      case 5:
        return 'Fri';    // ศุกร์
      case 6:
        return 'Sat';    // เสาร์
      case 7:
        return 'Sun';    // อาทิตย์
      default:
        return '';
    }
  }
}

/// CategorySummary - Model สำหรับสรุปรายจ่ายตามหมวดหมู่
/// เก็บข้อมูลสรุปของแต่ละหมวดหมู่
class CategorySummary {
  final ExpenseCategory category;     // หมวดหมู่
  final double totalAmount;          // ยอดรวม
  final int transactionCount;        // จำนวนรายการ
  final double percentage;           // เปอร์เซ็นต์

  CategorySummary({
    required this.category,
    required this.totalAmount,
    required this.transactionCount,
    required this.percentage,
  });

  /// สร้าง CategorySummary จาก JSON
  factory CategorySummary.fromJson(Map<String, dynamic> json) {
    return CategorySummary(
      category: ExpenseCategory.values.firstWhere(
        (e) => e.toString() == 'ExpenseCategory.${json['category']}',
        orElse: () => ExpenseCategory.others,
      ),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      transactionCount: json['transactionCount'] as int,
      percentage: (json['percentage'] as num).toDouble(),
    );
  }

  /// แปลง CategorySummary เป็น JSON
  Map<String, dynamic> toJson() {
    return {
      'category': category.toString().split('.').last,
      'totalAmount': totalAmount,
      'transactionCount': transactionCount,
      'percentage': percentage,
    };
  }

  /// สร้างสำเนาของ CategorySummary โดยแก้ไขบางฟิลด์
  CategorySummary copyWith({
    ExpenseCategory? category,
    double? totalAmount,
    int? transactionCount,
    double? percentage,
  }) {
    return CategorySummary(
      category: category ?? this.category,
      totalAmount: totalAmount ?? this.totalAmount,
      transactionCount: transactionCount ?? this.transactionCount,
      percentage: percentage ?? this.percentage,
    );
  }

  /// เปรียบเทียบ CategorySummary
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CategorySummary &&
        other.category == category &&
        other.totalAmount == totalAmount &&
        other.transactionCount == transactionCount &&
        other.percentage == percentage;
  }

  @override
  int get hashCode {
    return category.hashCode ^
        totalAmount.hashCode ^
        transactionCount.hashCode ^
        percentage.hashCode;
  }

  @override
  String toString() {
    return 'CategorySummary(category: $category, totalAmount: $totalAmount, transactionCount: $transactionCount, percentage: $percentage)';
  }

  /// ชื่อหมวดหมู่เป็นภาษาอังกฤษ
  /// ใช้สำหรับแสดงผลใน UI
  String get categoryName {
    switch (category) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.transport:
        return 'Transport';
      case ExpenseCategory.entertainment:
        return 'Entertainment';
      case ExpenseCategory.shopping:
        return 'Shopping';
      case ExpenseCategory.others:
        return 'Others';
    }
  }

  /// สีของหมวดหมู่สำหรับแสดงผล
  /// แต่ละหมวดหมู่มีสีประจำ
  Color get categoryColor {
    switch (category) {
      case ExpenseCategory.food:
        return Colors.orange;      // สีส้มสำหรับอาหาร
      case ExpenseCategory.transport:
        return Colors.blue;        // สีน้ำเงินสำหรับการเดินทาง
      case ExpenseCategory.entertainment:
        return Colors.purple;      // สีม่วงสำหรับความบันเทิง
      case ExpenseCategory.shopping:
        return Colors.pink;        // สีชมพูสำหรับการช้อปปิ้ง
      case ExpenseCategory.others:
        return Colors.grey;        // สีเทาสำหรับอื่นๆ
    }
  }

  /// ไอคอนของหมวดหมู่สำหรับแสดงผล
  /// แต่ละหมวดหมู่มีไอคอนประจำ
  IconData get categoryIcon {
    switch (category) {
      case ExpenseCategory.food:
        return Icons.restaurant;        // ไอคอนร้านอาหาร
      case ExpenseCategory.transport:
        return Icons.directions_car;    // ไอคอนรถยนต์
      case ExpenseCategory.entertainment:
        return Icons.movie;             // ไอคอนภาพยนตร์
      case ExpenseCategory.shopping:
        return Icons.shopping_bag;      // ไอคอนถุงช้อปปิ้ง
      case ExpenseCategory.others:
        return Icons.category;          // ไอคอนหมวดหมู่
    }
  }
}
