import 'package:flutter/material.dart';
import '../viewmodels/expense_viewmodel.dart';
import '../widgets/daily_chart_widget.dart';
import '../widgets/pie_chart_widget.dart';
import '../widgets/category_list_widget.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart' as custom;

class ExpenseHomeView extends StatefulWidget {
  const ExpenseHomeView({Key? key}) : super(key: key);

  @override
  State<ExpenseHomeView> createState() => _ExpenseHomeViewState();
}

/// จัดการ UI และเชื่อมต่อกับ ViewModel
class _ExpenseHomeViewState extends State<ExpenseHomeView> {
  late ExpenseViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ExpenseViewModel();
    _loadData();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  /// โหลดข้อมูลเมื่อเริ่มต้น
  Future<void> _loadData() async {
    await _viewModel.loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  /// สร้าง AppBar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text('Expense Tracker'),
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      elevation: 0,
    );
  }

  /// สร้างเนื้อหาหลัก
  Widget _buildBody() {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        // แสดง loading
        if (_viewModel.isLoading && !_viewModel.hasData) {
          return const LoadingWidget();
        }
        
         // แสดง error
         if (_viewModel.hasError) {
           return custom.ErrorWidget(
             message: _viewModel.error!,
           );
         }
        
        // แสดงข้อมูล
        return _buildMainContent();
      },
    );
  }

  /// สร้างเนื้อหาหลัก
  Widget _buildMainContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // กราฟรายรับรายจ่ายรายวัน
          DailyChartWidget(dailySummaries: _viewModel.dailySummaries),
          
          // กราฟวงกลมรายจ่ายตามหมวดหมู่
          PieChartWidget(categorySummaries: _viewModel.categorySummaries),
          
          // รายการตามหมวดหมู่
          CategoryListWidget(categorySummaries: _viewModel.categorySummaries),
        ],
      ),
    );
  }

}
