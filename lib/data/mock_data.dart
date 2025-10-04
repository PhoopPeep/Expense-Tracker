import '../models/expense_model.dart';

/// MockData
/// ข้อมูลรายจ่ายและรายรับ 7 วัน พร้อมหมวดหมู่
class MockDataService {
  // ==================== ข้อมูลรายจ่าย 7 วัน ====================
  // ข้อมูลรายจ่ายแบ่งตามวัน
  // แต่ละรายการมี: title(ชื่อ), amount(จำนวนเงิน), category(หมวดหมู่), day(วันที่)
  static final List<Map<String, dynamic>> _expenseData = [
    // Day 1 (6 days ago)
    {'title': 'Restaurant', 'amount': 450.0, 'category': 'food', 'day': 6},
    {'title': 'BTS', 'amount': 60.0, 'category': 'transport', 'day': 6},
    {'title': 'Netflix', 'amount': 199.0, 'category': 'entertainment', 'day': 6},
    {'title': 'Shopping', 'amount': 800.0, 'category': 'shopping', 'day': 6},
    
    // Day 2 (5 days ago)
    {'title': 'Grocery', 'amount': 350.0, 'category': 'food', 'day': 5},
    {'title': 'Grab', 'amount': 150.0, 'category': 'transport', 'day': 5},
    {'title': 'Movie', 'amount': 250.0, 'category': 'entertainment', 'day': 5},
    
    // Day 3 (4 days ago)
    {'title': 'Coffee', 'amount': 120.0, 'category': 'food', 'day': 4},
    {'title': 'BTS', 'amount': 45.0, 'category': 'transport', 'day': 4},
    {'title': 'Medicine', 'amount': 200.0, 'category': 'others', 'day': 4},
    
    // Day 4 (3 days ago)
    {'title': 'Dinner', 'amount': 600.0, 'category': 'food', 'day': 3},
    {'title': 'Gas', 'amount': 800.0, 'category': 'transport', 'day': 3},
    {'title': 'Electronics', 'amount': 1500.0, 'category': 'shopping', 'day': 3},
    {'title': 'Gaming', 'amount': 300.0, 'category': 'entertainment', 'day': 3},
    
    // Day 5 (2 days ago)
    {'title': 'Breakfast', 'amount': 180.0, 'category': 'food', 'day': 2},
    {'title': 'Taxi', 'amount': 200.0, 'category': 'transport', 'day': 2},
    {'title': 'Books', 'amount': 400.0, 'category': 'shopping', 'day': 2},
    
    // Day 6 (1 day ago)
    {'title': 'Lunch', 'amount': 280.0, 'category': 'food', 'day': 1},
    {'title': 'BTS Pass', 'amount': 180.0, 'category': 'transport', 'day': 1},
    {'title': 'Streaming', 'amount': 150.0, 'category': 'entertainment', 'day': 1},
    {'title': 'Bank Fee', 'amount': 50.0, 'category': 'others', 'day': 1},
    
    // Day 7 (Today)
    {'title': 'Coffee', 'amount': 100.0, 'category': 'food', 'day': 0},
    {'title': 'Grab Food', 'amount': 250.0, 'category': 'food', 'day': 0},
    {'title': 'BTS', 'amount': 60.0, 'category': 'transport', 'day': 0},
  ];

  // ==================== ข้อมูลรายรับ 7 วัน ====================
  // ข้อมูลรายรับแบ่งตามวัน
  // แต่ละรายการมี: title(ชื่อ), amount(จำนวนเงิน), day(วันที่)
  static final List<Map<String, dynamic>> _incomeData = [
    {'title': 'Salary', 'amount': 4000.0, 'day': 6},
    {'title': 'Freelance', 'amount': 2000.0, 'day': 5},
    {'title': 'Investment', 'amount': 500.0, 'day': 3},
    {'title': 'Part-time', 'amount': 800.0, 'day': 2},
    {'title': 'Cashback', 'amount': 100.0, 'day': 1},
    {'title': 'Bonus', 'amount': 1500.0, 'day': 0},
  ];

  // ==================== ฟังก์ชันแปลงข้อมูล ====================
  
  /// แปลงข้อมูลรายจ่ายจาก Array เป็น List<Expense>
  /// คำนวณวันที่จริงจาก day offset และสร้าง Expense objects
  static List<Expense> getMockExpenses() {
    final now = DateTime.now();
    return _expenseData.map((data) {
      final date = now.subtract(Duration(days: data['day']));
      return Expense(
        id: 'exp_${date.millisecondsSinceEpoch}_${data['title']}',
        title: data['title'],
        amount: data['amount'],
        category: _getCategoryFromString(data['category']),
        date: date,
        description: 'Mock expense data',
      );
    }).toList();
  }

  /// แปลงข้อมูลรายรับจาก Array เป็น List<Income>
  /// คำนวณวันที่จริงจาก day offset และสร้าง Income objects
  static List<Income> getMockIncomes() {
    final now = DateTime.now();
    return _incomeData.map((data) {
      final date = now.subtract(Duration(days: data['day']));
      return Income(
        id: 'inc_${date.millisecondsSinceEpoch}_${data['title']}',
        title: data['title'],
        amount: data['amount'],
        date: date,
        description: 'Mock income data',
      );
    }).toList();
  }

  /// แปลง String เป็น ExpenseCategory enum
  /// ใช้สำหรับแปลงข้อมูลจาก Array เป็น enum ที่ถูกต้อง
  static ExpenseCategory _getCategoryFromString(String category) {
    switch (category) {
      case 'food':
        return ExpenseCategory.food;
      case 'transport':
        return ExpenseCategory.transport;
      case 'entertainment':
        return ExpenseCategory.entertainment;
      case 'shopping':
        return ExpenseCategory.shopping;
      case 'others':
        return ExpenseCategory.others;
      default:
        return ExpenseCategory.others;
    }
  }

  // ==================== ฟังก์ชันสรุปข้อมูล ====================
  
  /// สร้างสรุปรายรับรายจ่ายรายวัน
  /// รวมข้อมูลรายรับและรายจ่ายของแต่ละวัน และคำนวณยอดคงเหลือ
  static List<DailySummary> getDailySummaries() {
    final expenses = getMockExpenses();
    final incomes = getMockIncomes();
    final now = DateTime.now();
    final summaries = <DailySummary>[];
    
    // วนลูป 7 วัน (จาก 6 วันที่แล้ว ถึงวันนี้)
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dayStart = DateTime(date.year, date.month, date.day);
      final dayEnd = dayStart.add(Duration(days: 1));
      
      // กรองรายจ่ายและรายรับของวันนั้นๆ
      final dayExpenses = expenses.where((expense) =>
          expense.date.isAfter(dayStart) && expense.date.isBefore(dayEnd)).toList();
      final dayIncomes = incomes.where((income) =>
          income.date.isAfter(dayStart) && income.date.isBefore(dayEnd)).toList();
      
      // คำนวณยอดรวมรายจ่ายและรายรับของวันนั้น
      final totalExpense = dayExpenses.fold(0.0, (sum, expense) => sum + expense.amount);
      final totalIncome = dayIncomes.fold(0.0, (sum, income) => sum + income.amount);
      
      // สร้างสรุปข้อมูลรายวัน
      summaries.add(DailySummary(
        date: date,
        totalIncome: totalIncome,
        totalExpense: totalExpense,
      ));
    }
    
    return summaries;
  }

  /// สร้างสรุปรายจ่ายตามหมวดหมู่
  /// คำนวณยอดรวม จำนวนรายการ และเปอร์เซ็นต์ของแต่ละหมวดหมู่
  static List<CategorySummary> getCategorySummaries() {
    final expenses = getMockExpenses();
    final totalExpense = expenses.fold(0.0, (sum, expense) => sum + expense.amount);
    
    // สร้าง Map เพื่อเก็บยอดรวมและจำนวนรายการของแต่ละหมวดหมู่
    final categoryTotals = <ExpenseCategory, double>{};
    final categoryCounts = <ExpenseCategory, int>{};
    
    // วนลูปผ่านรายจ่ายทั้งหมดเพื่อจัดกลุ่มตามหมวดหมู่
    for (final expense in expenses) {
      categoryTotals[expense.category] = (categoryTotals[expense.category] ?? 0) + expense.amount;
      categoryCounts[expense.category] = (categoryCounts[expense.category] ?? 0) + 1;
    }
    
    // แปลงข้อมูลเป็น CategorySummary และเรียงลำดับตามยอดเงิน (มากไปน้อย)
    return categoryTotals.entries.map((entry) {
      final category = entry.key;
      final amount = entry.value;
      final count = categoryCounts[category] ?? 0;
      final percentage = totalExpense > 0 ? (amount / totalExpense * 100).toDouble() : 0.0;
      
      return CategorySummary(
        category: category,
        totalAmount: amount,
        transactionCount: count,
        percentage: percentage,
      );
    }).toList()
      ..sort((a, b) => b.totalAmount.compareTo(a.totalAmount));
  }
}
