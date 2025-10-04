import 'package:flutter/material.dart';
import '../models/expense_model.dart';
import '../services/expense_service.dart';

/// ใช้ ChangeNotifier เพื่อแจ้งเตือน UI เมื่อข้อมูลเปลี่ยนแปลง
class ExpenseViewModel extends ChangeNotifier {
  final ExpenseService _expenseService = ExpenseService();
  
  // ข้อมูลสรุปรายรับรายจ่ายรายวัน
  List<DailySummary> _dailySummaries = [];
  
  // ข้อมูลสรุปรายจ่ายตามหมวดหมู่
  List<CategorySummary> _categorySummaries = [];
  
  // สถานะการโหลดข้อมูล
  bool _isLoading = false;
  
  // ข้อผิดพลาด
  String? _error;
  
  /// ข้อมูลสรุปรายรับรายจ่ายรายวัน
  List<DailySummary> get dailySummaries => _dailySummaries;
  
  /// ข้อมูลสรุปรายจ่ายตามหมวดหมู่
  List<CategorySummary> get categorySummaries => _categorySummaries;
  
  /// สถานะการโหลดข้อมูล
  bool get isLoading => _isLoading;
  
  /// ข้อผิดพลาด
  String? get error => _error;
  
  /// ยอดรวมรายรับทั้งหมด
  double get totalIncome => _dailySummaries.fold(0.0, (sum, day) => sum + day.totalIncome);
  
  /// ยอดรวมรายจ่ายทั้งหมด
  double get totalExpense => _dailySummaries.fold(0.0, (sum, day) => sum + day.totalExpense);
  
  /// ยอดคงเหลือทั้งหมด
  double get totalBalance => totalIncome - totalExpense;
  
  /// จำนวนวันที่มีข้อมูล
  int get totalDays => _dailySummaries.length;
  
  /// จำนวนหมวดหมู่ทั้งหมด
  int get totalCategories => _categorySummaries.length;
  
  /// โหลดข้อมูลทั้งหมด
  /// เรียกใช้เมื่อเริ่มต้นแอปหรือต้องการรีเฟรชข้อมูล
  Future<void> loadData() async {
    _setLoading(true);
    _clearError();
    
    try {
      // โหลดข้อมูลสรุปรายรับรายจ่ายรายวัน
      _dailySummaries = await _expenseService.getDailySummaries();
      
      // โหลดข้อมูลสรุปรายจ่ายตามหมวดหมู่
      _categorySummaries = await _expenseService.getCategorySummaries();
      
      // แจ้งเตือน UI ให้อัปเดต
      notifyListeners();
    } catch (e) {
      _setError('Error loading data: $e');
    } finally {
      _setLoading(false);
    }
  }
  
  /// รีเฟรชข้อมูล
  /// เรียกใช้เมื่อต้องการโหลดข้อมูลใหม่
  Future<void> refreshData() async {
    await loadData();
  }
  
  /// คิดยอดรวมรายจ่ายตามหมวดหมู่
  /// ใช้สำหรับกรองหรือค้นหาข้อมูล
  double getTotalExpenseByCategory(ExpenseCategory category) {
    return _categorySummaries
        .where((summary) => summary.category == category)
        .fold(0.0, (sum, summary) => sum + summary.totalAmount);
  }
  
  /// คิดยอดรวมรายจ่ายในวันที่เฉพาะ
  /// ใช้สำหรับกรองข้อมูลตามวันที่
  double getTotalExpenseByDate(DateTime date) {
    final dayStart = DateTime(date.year, date.month, date.day);
    final dayEnd = dayStart.add(const Duration(days: 1));
    
    return _dailySummaries
        .where((summary) => 
            summary.date.isAfter(dayStart) && 
            summary.date.isBefore(dayEnd))
        .fold(0.0, (sum, summary) => sum + summary.totalExpense);
  }
  
  /// คิดยอดรวมรายรับในวันที่เฉพาะ
  /// ใช้สำหรับกรองข้อมูลตามวันที่
  double getTotalIncomeByDate(DateTime date) {
    final dayStart = DateTime(date.year, date.month, date.day);
    final dayEnd = dayStart.add(const Duration(days: 1));
    
    return _dailySummaries
        .where((summary) => 
            summary.date.isAfter(dayStart) && 
            summary.date.isBefore(dayEnd))
        .fold(0.0, (sum, summary) => sum + summary.totalIncome);
  }
  
  /// คิดยอดเฉลี่ยรายจ่ายต่อวัน
  /// ใช้สำหรับแสดงสถิติ
  double get averageDailyExpense {
    if (_dailySummaries.isEmpty) return 0.0;
    return totalExpense / _dailySummaries.length;
  }
  
  /// คิดยอดเฉลี่ยรายรับต่อวัน
  /// ใช้สำหรับแสดงสถิติ
  double get averageDailyIncome {
    if (_dailySummaries.isEmpty) return 0.0;
    return totalIncome / _dailySummaries.length;
  }
  
  /// หาวันที่มีรายจ่ายสูงสุด
  /// ใช้สำหรับแสดงสถิติ
  DailySummary? get highestExpenseDay {
    if (_dailySummaries.isEmpty) return null;
    return _dailySummaries.reduce((a, b) => 
        a.totalExpense > b.totalExpense ? a : b);
  }
  
  /// หาวันที่มีรายจ่ายต่ำสุด
  /// ใช้สำหรับแสดงสถิติ
  DailySummary? get lowestExpenseDay {
    if (_dailySummaries.isEmpty) return null;
    return _dailySummaries.reduce((a, b) => 
        a.totalExpense < b.totalExpense ? a : b);
  }
  
  /// หมวดหมู่ที่มีรายจ่ายสูงสุด
  /// ใช้สำหรับแสดงสถิติ
  CategorySummary? get highestExpenseCategory {
    if (_categorySummaries.isEmpty) return null;
    return _categorySummaries.reduce((a, b) => 
        a.totalAmount > b.totalAmount ? a : b);
  }

  
  /// ตั้งค่าสถานะการโหลดข้อมูล
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
  
  /// ตั้งค่าข้อผิดพลาด
  void _setError(String error) {
    _error = error;
    notifyListeners();
  }
  
  /// ล้างข้อผิดพลาด
  void _clearError() {
    _error = null;
  }
  
  /// ตรวจสอบว่ามีข้อมูลหรือไม่
  bool get hasData => _dailySummaries.isNotEmpty && _categorySummaries.isNotEmpty;
  
  /// ตรวจสอบว่ามีข้อผิดพลาดหรือไม่
  bool get hasError => _error != null;
}
