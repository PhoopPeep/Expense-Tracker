import '../models/expense_model.dart';
import '../data/mock_data.dart';

class ExpenseService {
  
  // Cache สำหรับเก็บข้อมูลที่โหลดแล้ว
  List<DailySummary>? _cachedDailySummaries;
  List<CategorySummary>? _cachedCategorySummaries;
  
  // ข้อมูลรายจ่ายและรายรับ
  List<Expense>? _cachedExpenses;
  List<Income>? _cachedIncomes;

  
  /// ดึงข้อมูลสรุปรายรับรายจ่ายรายวัน
  Future<List<DailySummary>> getDailySummaries() async {
    // delayโหลดข้อมูล
    await Future.delayed(const Duration(milliseconds: 500));
    
    // ใช้ cache ถ้ามี
    if (_cachedDailySummaries != null) {
      return _cachedDailySummaries!;
    }
    
    // โหลดข้อมูลใหม่
    _cachedDailySummaries = MockDataService.getDailySummaries();
    return _cachedDailySummaries!;
  }
  
  /// ดึงข้อมูลสรุปรายจ่ายตามหมวดหมู่
  Future<List<CategorySummary>> getCategorySummaries() async {
    // delayโหลดข้อมูล
    await Future.delayed(const Duration(milliseconds: 300));
    
    // ใช้ cache ถ้ามี
    if (_cachedCategorySummaries != null) {
      return _cachedCategorySummaries!;
    }
    
    // โหลดข้อมูลใหม่
    _cachedCategorySummaries = MockDataService.getCategorySummaries();
    return _cachedCategorySummaries!;
  }
  
  /// ดึงข้อมูลรายจ่ายทั้งหมด
  Future<List<Expense>> getExpenses() async {
    // delayโหลดข้อมูล
    await Future.delayed(const Duration(milliseconds: 200));
    
    // ใช้ cache ถ้ามี
    if (_cachedExpenses != null) {
      return _cachedExpenses!;
    }
    
    // โหลดข้อมูลใหม่
    _cachedExpenses = MockDataService.getMockExpenses();
    return _cachedExpenses!;
  }
  
  /// ดึงข้อมูลรายรับทั้งหมด
  Future<List<Income>> getIncomes() async {
    // delayโหลดข้อมูล
    await Future.delayed(const Duration(milliseconds: 200));
    
    // ใช้ cache ถ้ามี
    if (_cachedIncomes != null) {
      return _cachedIncomes!;
    }
    
    // โหลดข้อมูลใหม่
    _cachedIncomes = MockDataService.getMockIncomes();
    return _cachedIncomes!;
  }
  
  /// ดึงข้อมูลรายจ่ายตามหมวดหมู่
  /// ใช้สำหรับกรองข้อมูล
  Future<List<Expense>> getExpensesByCategory(ExpenseCategory category) async {
    final expenses = await getExpenses();
    return expenses.where((expense) => expense.category == category).toList();
  }
  
  /// ดึงข้อมูลรายจ่ายตามวันที่
  /// ใช้สำหรับกรองข้อมูล
  Future<List<Expense>> getExpensesByDate(DateTime date) async {
    final expenses = await getExpenses();
    final dayStart = DateTime(date.year, date.month, date.day);
    final dayEnd = dayStart.add(const Duration(days: 1));
    
    return expenses.where((expense) => 
        expense.date.isAfter(dayStart) && 
        expense.date.isBefore(dayEnd)).toList();
  }
  
  /// ดึงข้อมูลรายจ่ายตามช่วงวันที่
  /// ใช้สำหรับกรองข้อมูล
  Future<List<Expense>> getExpensesByDateRange(DateTime startDate, DateTime endDate) async {
    final expenses = await getExpenses();
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day).add(const Duration(days: 1));
    
    return expenses.where((expense) => 
        expense.date.isAfter(start) && 
        expense.date.isBefore(end)).toList();
  }
  
  /// คิดยอดรวมรายจ่ายตามหมวดหมู่
  /// ใช้สำหรับคำนวณสถิติ
  Future<double> getTotalExpenseByCategory(ExpenseCategory category) async {
    final expenses = await getExpensesByCategory(category);
    return expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
  }
  
  /// คิดยอดรวมรายจ่ายในวันที่เฉพาะ
  /// ใช้สำหรับคำนวณสถิติ
  Future<double> getTotalExpenseByDate(DateTime date) async {
    final expenses = await getExpensesByDate(date);
    return expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
  }
  
  /// คิดยอดรวมรายจ่ายในช่วงวันที่
  /// ใช้สำหรับคำนวณสถิติ
  Future<double> getTotalExpenseByDateRange(DateTime startDate, DateTime endDate) async {
    final expenses = await getExpensesByDateRange(startDate, endDate);
    return expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
  }
  
  /// คิดยอดรวมรายรับในวันที่เฉพาะ
  /// ใช้สำหรับคำนวณสถิติ
  Future<double> getTotalIncomeByDate(DateTime date) async {
    final incomes = await getIncomes();
    final dayStart = DateTime(date.year, date.month, date.day);
    final dayEnd = dayStart.add(const Duration(days: 1));
    
    final dayIncomes = incomes.where((income) => 
        income.date.isAfter(dayStart) && 
        income.date.isBefore(dayEnd)).toList();
    
    return dayIncomes.fold<double>(0.0, (sum, income) => sum + income.amount);
  }
  
  /// คิดยอดรวมรายรับในช่วงวันที่
  /// ใช้สำหรับคำนวณสถิติ
  Future<double> getTotalIncomeByDateRange(DateTime startDate, DateTime endDate) async {
    final incomes = await getIncomes();
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day).add(const Duration(days: 1));
    
    final rangeIncomes = incomes.where((income) => 
        income.date.isAfter(start) && 
        income.date.isBefore(end)).toList();
    
    return rangeIncomes.fold<double>(0.0, (sum, income) => sum + income.amount);
  }
  
  /// คิดยอดเฉลี่ยรายจ่ายต่อวัน
  /// ใช้สำหรับคำนวณสถิติ
  Future<double> getAverageDailyExpense() async {
    final dailySummaries = await getDailySummaries();
    if (dailySummaries.isEmpty) return 0.0;
    
    final totalExpense = dailySummaries.fold(0.0, (sum, day) => sum + day.totalExpense);
    return totalExpense / dailySummaries.length;
  }
  
  /// คิดยอดเฉลี่ยรายรับต่อวัน
  /// ใช้สำหรับคำนวณสถิติ
  Future<double> getAverageDailyIncome() async {
    final dailySummaries = await getDailySummaries();
    if (dailySummaries.isEmpty) return 0.0;
    
    final totalIncome = dailySummaries.fold(0.0, (sum, day) => sum + day.totalIncome);
    return totalIncome / dailySummaries.length;
  }
  
  /// คิดยอดเฉลี่ยรายจ่ายต่อหมวดหมู่
  /// ใช้สำหรับคำนวณสถิติ
  Future<double> getAverageExpenseByCategory(ExpenseCategory category) async {
    final expenses = await getExpensesByCategory(category);
    if (expenses.isEmpty) return 0.0;
    
    final totalAmount = expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
    return totalAmount / expenses.length;
  }
  
  /// ล้าง cache
  /// ใช้เมื่อต้องการโหลดข้อมูลใหม่
  void clearCache() {
    _cachedDailySummaries = null;
    _cachedCategorySummaries = null;
    _cachedExpenses = null;
    _cachedIncomes = null;
  }
  
  /// ตรวจสอบว่ามี cache หรือไม่
  bool get hasCachedData => 
      _cachedDailySummaries != null && 
      _cachedCategorySummaries != null;
}
