import 'package:flutter/material.dart';
import '../models/expense_model.dart';
import '../services/expense_service.dart';

class ExpenseViewModel extends ChangeNotifier {
  final ExpenseService _expenseService = ExpenseService();
  
  List<DailySummary> _dailySummaries = [];
  
  List<CategorySummary> _categorySummaries = [];
  
  bool _isLoading = false;

  String? _error;
  
  List<DailySummary> get dailySummaries => _dailySummaries;
  
  List<CategorySummary> get categorySummaries => _categorySummaries;
  
  bool get isLoading => _isLoading;
  
  String? get error => _error;
  
  double get totalIncome => _dailySummaries.fold(0.0, (sum, day) => sum + day.totalIncome);
  
  double get totalExpense => _dailySummaries.fold(0.0, (sum, day) => sum + day.totalExpense);
  
  double get totalBalance => totalIncome - totalExpense;
  
  int get totalDays => _dailySummaries.length;
  
  int get totalCategories => _categorySummaries.length;
  
  Future<void> loadData() async {
    _setLoading(true);
    _clearError();
    
    try {
      _dailySummaries = await _expenseService.getDailySummaries();
      
      _categorySummaries = await _expenseService.getCategorySummaries();
      
      notifyListeners();
    } catch (e) {
      _setError('Error loading data: $e');
    } finally {
      _setLoading(false);
    }
  }
  
  Future<void> refreshData() async {
    await loadData();
  }

  double getTotalExpenseByCategory(ExpenseCategory category) {
    return _categorySummaries
        .where((summary) => summary.category == category)
        .fold(0.0, (sum, summary) => sum + summary.totalAmount);
  }
  
  double getTotalExpenseByDate(DateTime date) {
    final dayStart = DateTime(date.year, date.month, date.day);
    final dayEnd = dayStart.add(const Duration(days: 1));
    
    return _dailySummaries
        .where((summary) => 
            summary.date.isAfter(dayStart) && 
            summary.date.isBefore(dayEnd))
        .fold(0.0, (sum, summary) => sum + summary.totalExpense);
  }
  
  double getTotalIncomeByDate(DateTime date) {
    final dayStart = DateTime(date.year, date.month, date.day);
    final dayEnd = dayStart.add(const Duration(days: 1));
    
    return _dailySummaries
        .where((summary) => 
            summary.date.isAfter(dayStart) && 
            summary.date.isBefore(dayEnd))
        .fold(0.0, (sum, summary) => sum + summary.totalIncome);
  }
  
  double get averageDailyExpense {
    if (_dailySummaries.isEmpty) return 0.0;
    return totalExpense / _dailySummaries.length;
  }
  
  double get averageDailyIncome {
    if (_dailySummaries.isEmpty) return 0.0;
    return totalIncome / _dailySummaries.length;
  }
  
  DailySummary? get highestExpenseDay {
    if (_dailySummaries.isEmpty) return null;
    return _dailySummaries.reduce((a, b) => 
        a.totalExpense > b.totalExpense ? a : b);
  }
  
  DailySummary? get lowestExpenseDay {
    if (_dailySummaries.isEmpty) return null;
    return _dailySummaries.reduce((a, b) => 
        a.totalExpense < b.totalExpense ? a : b);
  }
  
  CategorySummary? get highestExpenseCategory {
    if (_categorySummaries.isEmpty) return null;
    return _categorySummaries.reduce((a, b) => 
        a.totalAmount > b.totalAmount ? a : b);
  }

  
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
  
  void _setError(String error) {
    _error = error;
    notifyListeners();
  }
  
  void _clearError() {
    _error = null;
  }
  
  bool get hasData => _dailySummaries.isNotEmpty && _categorySummaries.isNotEmpty;
  
  bool get hasError => _error != null;
}
