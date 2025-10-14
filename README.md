# FL_Chart Usage in Expense Tracker

## What is fl_chart?

`fl_chart` is a Flutter library for creating beautiful, animated, and interactive charts. This app uses **version 0.66.2**.

---

## Charts in This App

### 1. 🥧 **Pie Chart** - Expense by Category
**File**: `lib/widgets/pie_chart_widget.dart`

**Shows**: Distribution of expenses across 5 categories (Food, Transport, Entertainment, Shopping, Others)

**Features**:
- Donut chart with center hole
- Animated entry (1.5s)
- Color-coded categories
- Percentage labels on slices
- Icon badges outside chart
- Legend with amounts

**Data Model**: `CategorySummary`
```dart
class CategorySummary {
  final ExpenseCategory category;  // food, transport, etc.
  final double totalAmount;        // ฿450, ฿800, etc.
  final double percentage;         // 25.5%, 30.2%, etc.
  Color get categoryColor;         // Orange, Blue, etc.
  IconData get categoryIcon;       // Icons.restaurant, etc.
}
```

---

### 2. 📊 **Bar Chart** - Daily Income vs Expense
**File**: `lib/widgets/daily_chart_widget.dart`

**Shows**: Last 7 days of income (green) vs expenses (red)

**Features**:
- Grouped bars (2 per day)
- Animated entry (2s)
- Day labels on X-axis
- Currency amounts on Y-axis
- Interactive tooltips
- Summary stats below chart

**Data Model**: `DailySummary`
```dart
class DailySummary {
  final DateTime date;
  final double totalIncome;   // Green bar height
  final double totalExpense;  // Red bar height
  String get dayName;         // "Mon", "Tue"
  String get formattedDate;   // "9/10"
}
```

---

## Data Flow

```
MockData → Service → ViewModel → View → Chart Widgets
```

### Step-by-Step Connection

#### 1. **Data Source** - `lib/data/mock_data.dart`
```dart
class MockDataService {
  static List<DailySummary> getDailySummaries() { ... }      // For Bar Chart
  static List<CategorySummary> getCategorySummaries() { ... } // For Pie Chart
}
```

#### 2. **Service** - `lib/services/expense_service.dart`
```dart
class ExpenseService {
  Future<List<DailySummary>> getDailySummaries() async {
    return MockDataService.getDailySummaries();
  }
  
  Future<List<CategorySummary>> getCategorySummaries() async {
    return MockDataService.getCategorySummaries();
  }
}
```

#### 3. **ViewModel** - `lib/viewmodels/expense_viewmodel.dart`
```dart
class ExpenseViewModel extends ChangeNotifier {
  List<DailySummary> _dailySummaries = [];
  List<CategorySummary> _categorySummaries = [];
  
  Future<void> loadData() async {
    _dailySummaries = await _expenseService.getDailySummaries();
    _categorySummaries = await _expenseService.getCategorySummaries();
    notifyListeners(); // ⚡ Updates UI
  }
}
```

#### 4. **View** - `lib/views/expense_home_view.dart`
```dart
class _ExpenseHomeViewState extends State<ExpenseHomeView> {
  late ExpenseViewModel _viewModel;

  @override
  void initState() {
    _viewModel = ExpenseViewModel();
    _viewModel.loadData(); // 🚀 Loads data on start
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ✅ Passes data to charts
        DailyChartWidget(dailySummaries: _viewModel.dailySummaries),
        PieChartWidget(categorySummaries: _viewModel.categorySummaries),
      ],
    );
  }
}
```

#### 5. **Chart Widgets** - Transform data to fl_chart format
```dart
// Bar Chart
BarChartGroupData(
  x: dayIndex,
  barRods: [
    BarChartRodData(toY: summary.totalIncome, color: Colors.green),
    BarChartRodData(toY: summary.totalExpense, color: Colors.red),
  ],
)

// Pie Chart
PieChartSectionData(
  value: summary.totalAmount,
  color: summary.categoryColor,
  title: '${summary.percentage}%',
)
```

---

## Key Connections

| Layer | File | Purpose | Output |
|-------|------|---------|--------|
| **Data** | `mock_data.dart` | Raw data source | Lists of expenses/income |
| **Service** | `expense_service.dart` | Fetch & cache | `DailySummary`, `CategorySummary` |
| **ViewModel** | `expense_viewmodel.dart` | State management | Notifies UI of changes |
| **View** | `expense_home_view.dart` | UI coordinator | Passes data to widgets |
| **Widgets** | `pie_chart_widget.dart`<br>`daily_chart_widget.dart` | Visualization | Rendered charts |

---

## How to Use Your Own Data

**Option 1**: Replace mock data in `mock_data.dart`

**Option 2**: Create API service and modify `ExpenseService`:
```dart
Future<List<DailySummary>> getDailySummaries() async {
  final response = await http.get('your-api-url');
  return parseDailySummaries(response);
}
```

**Option 3**: Use local database (sqflite/hive) in `ExpenseService`

**Important**: ViewModel and Chart widgets remain unchanged! Just return the same models: `DailySummary` and `CategorySummary`.

---

## Installation

```yaml
# pubspec.yaml
dependencies:
  fl_chart: ^0.66.2
```

```dart
import 'package:fl_chart/fl_chart.dart';
```

---

## Summary

✅ **Pie Chart** visualizes expense distribution by category  
✅ **Bar Chart** compares daily income vs expenses  
✅ **Clean architecture** separates data, logic, and UI  
✅ **Easy to modify** - swap data source without changing charts  
✅ **Interactive & animated** - smooth UX with touch support

**Result**: Clear financial insights at a glance! 💡📈
