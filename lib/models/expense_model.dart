import 'package:flutter/material.dart';

enum ExpenseCategory {
  food,           
  transport,     
  entertainment, 
  shopping,      
  others,        
}

class Expense {
  final String id;                   
  final String title;                 
  final double amount;                
  final ExpenseCategory category;     
  final DateTime date;                
  final String? description;          

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.description,
  });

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

  Color get categoryColor {
    switch (category) {
      case ExpenseCategory.food:
        return Colors.orange;      
      case ExpenseCategory.transport:
        return Colors.blue;        
      case ExpenseCategory.entertainment:
        return Colors.purple;      
      case ExpenseCategory.shopping:
        return Colors.pink;        
      case ExpenseCategory.others:
        return Colors.grey;        
    }
  }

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

  IconData get categoryIcon {
    switch (category) {
      case ExpenseCategory.food:
        return Icons.restaurant;        
      case ExpenseCategory.transport:
        return Icons.directions_car;    
      case ExpenseCategory.entertainment:
        return Icons.movie;            
      case ExpenseCategory.shopping:
        return Icons.shopping_bag;     
      case ExpenseCategory.others:
        return Icons.category;         
    }
  }
}

class Income {
  final String id;                   
  final String title;                
  final double amount;               
  final DateTime date;               
  final String? description;         

  Income({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    this.description,
  });

  factory Income.fromJson(Map<String, dynamic> json) {
    return Income(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'description': description,
    };
  }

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

class DailySummary {
  final DateTime date;               
  final double totalIncome;          
  final double totalExpense;         
  final double balance;             

  DailySummary({
    required this.date,
    required this.totalIncome,
    required this.totalExpense,
  }) : balance = totalIncome - totalExpense; 

  factory DailySummary.fromJson(Map<String, dynamic> json) {
    return DailySummary(
      date: DateTime.parse(json['date'] as String),
      totalIncome: (json['totalIncome'] as num).toDouble(),
      totalExpense: (json['totalExpense'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'totalIncome': totalIncome,
      'totalExpense': totalExpense,
      'balance': balance,
    };
  }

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

  String get formattedDate {
    return '${date.day}/${date.month}';
  }

  String get dayName {
    switch (date.weekday) {
      case 1:
        return 'Mon';    
      case 2:
        return 'Tue';    
      case 3:
        return 'Wed';    
      case 4:
        return 'Thu';    
      case 5:
        return 'Fri';    
      case 6:
        return 'Sat';    
      case 7:
        return 'Sun';    
      default:
        return '';
    }
  }
}

class CategorySummary {
  final ExpenseCategory category;    
  final double totalAmount;         
  final int transactionCount;       
  final double percentage;          

  CategorySummary({
    required this.category,
    required this.totalAmount,
    required this.transactionCount,
    required this.percentage,
  });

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

  Map<String, dynamic> toJson() {
    return {
      'category': category.toString().split('.').last,
      'totalAmount': totalAmount,
      'transactionCount': transactionCount,
      'percentage': percentage,
    };
  }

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

  Color get categoryColor {
    switch (category) {
      case ExpenseCategory.food:
        return Colors.orange;      
      case ExpenseCategory.transport:
        return Colors.blue;        
      case ExpenseCategory.entertainment:
        return Colors.purple;      
      case ExpenseCategory.shopping:
        return Colors.pink;        
      case ExpenseCategory.others:
        return Colors.grey;        
    }
  }

  IconData get categoryIcon {
    switch (category) {
      case ExpenseCategory.food:
        return Icons.restaurant;        
      case ExpenseCategory.transport:
        return Icons.directions_car;    
      case ExpenseCategory.entertainment:
        return Icons.movie;            
      case ExpenseCategory.shopping:
        return Icons.shopping_bag;     
      case ExpenseCategory.others:
        return Icons.category;         
    }
  }
}
