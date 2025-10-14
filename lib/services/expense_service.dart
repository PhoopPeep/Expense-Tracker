import '../models/expense_model.dart';
import '../data/mock_data.dart';

class ExpenseService {
  
  List<DailySummary>? _cachedDailySummaries;
  List<CategorySummary>? _cachedCategorySummaries;
  
  List<Expense>? _cachedExpenses;
  List<Income>? _cachedIncomes;

  
  Future<List<DailySummary>> getDailySummaries() async {

    await Future.delayed(const Duration(milliseconds: 500));
    
    if (_cachedDailySummaries != null) {
      return _cachedDailySummaries!;
    }
    
    _cachedDailySummaries = MockDataService.getDailySummaries();
    return _cachedDailySummaries!;
  }
  
  Future<List<CategorySummary>> getCategorySummaries() async {

    await Future.delayed(const Duration(milliseconds: 300));
    
    if (_cachedCategorySummaries != null) {
      return _cachedCategorySummaries!;
    }
    
    _cachedCategorySummaries = MockDataService.getCategorySummaries();
    return _cachedCategorySummaries!;
  }
  
  Future<List<Expense>> getExpenses() async {

    await Future.delayed(const Duration(milliseconds: 200));
    
    if (_cachedExpenses != null) {
      return _cachedExpenses!;
    }
    
    _cachedExpenses = MockDataService.getMockExpenses();
    return _cachedExpenses!;
  }
  
  Future<List<Income>> getIncomes() async {

    await Future.delayed(const Duration(milliseconds: 200));
    
    if (_cachedIncomes != null) {
      return _cachedIncomes!;
    }
    
    _cachedIncomes = MockDataService.getMockIncomes();
    return _cachedIncomes!;
  }
  
  Future<List<Expense>> getExpensesByCategory(ExpenseCategory category) async {
    final expenses = await getExpenses();
    return expenses.where((expense) => expense.category == category).toList();
  }
  
  Future<List<Expense>> getExpensesByDate(DateTime date) async {
    final expenses = await getExpenses();
    final dayStart = DateTime(date.year, date.month, date.day);
    final dayEnd = dayStart.add(const Duration(days: 1));
    
    return expenses.where((expense) => 
        expense.date.isAfter(dayStart) && 
        expense.date.isBefore(dayEnd)).toList();
  }
  
  Future<List<Expense>> getExpensesByDateRange(DateTime startDate, DateTime endDate) async {
    final expenses = await getExpenses();
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day).add(const Duration(days: 1));
    
    return expenses.where((expense) => 
        expense.date.isAfter(start) && 
        expense.date.isBefore(end)).toList();
  }
  

  Future<double> getTotalExpenseByCategory(ExpenseCategory category) async {
    final expenses = await getExpensesByCategory(category);
    return expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
  }
  

  Future<double> getTotalExpenseByDate(DateTime date) async {
    final expenses = await getExpensesByDate(date);
    return expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
  }
  

  Future<double> getTotalExpenseByDateRange(DateTime startDate, DateTime endDate) async {
    final expenses = await getExpensesByDateRange(startDate, endDate);
    return expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
  }
  

  Future<double> getTotalIncomeByDate(DateTime date) async {
    final incomes = await getIncomes();
    final dayStart = DateTime(date.year, date.month, date.day);
    final dayEnd = dayStart.add(const Duration(days: 1));
    
    final dayIncomes = incomes.where((income) => 
        income.date.isAfter(dayStart) && 
        income.date.isBefore(dayEnd)).toList();
    
    return dayIncomes.fold<double>(0.0, (sum, income) => sum + income.amount);
  }
  

  Future<double> getTotalIncomeByDateRange(DateTime startDate, DateTime endDate) async {
    final incomes = await getIncomes();
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day).add(const Duration(days: 1));
    
    final rangeIncomes = incomes.where((income) => 
        income.date.isAfter(start) && 
        income.date.isBefore(end)).toList();
    
    return rangeIncomes.fold<double>(0.0, (sum, income) => sum + income.amount);
  }
  

  Future<double> getAverageDailyExpense() async {
    final dailySummaries = await getDailySummaries();
    if (dailySummaries.isEmpty) return 0.0;
    
    final totalExpense = dailySummaries.fold(0.0, (sum, day) => sum + day.totalExpense);
    return totalExpense / dailySummaries.length;
  }
  

  Future<double> getAverageDailyIncome() async {
    final dailySummaries = await getDailySummaries();
    if (dailySummaries.isEmpty) return 0.0;
    
    final totalIncome = dailySummaries.fold(0.0, (sum, day) => sum + day.totalIncome);
    return totalIncome / dailySummaries.length;
  }
  

  Future<double> getAverageExpenseByCategory(ExpenseCategory category) async {
    final expenses = await getExpensesByCategory(category);
    if (expenses.isEmpty) return 0.0;
    
    final totalAmount = expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
    return totalAmount / expenses.length;
  }
  
  void clearCache() {
    _cachedDailySummaries = null;
    _cachedCategorySummaries = null;
    _cachedExpenses = null;
    _cachedIncomes = null;
  }
  
  bool get hasCachedData => 
      _cachedDailySummaries != null && 
      _cachedCategorySummaries != null;
}
