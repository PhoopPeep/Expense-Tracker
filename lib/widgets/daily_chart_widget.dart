import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/expense_model.dart';

/// DailyChartWidget - Widget สำหรับแสดงกราฟรายรับรายจ่ายรายวัน
/// ใช้ fl_chart library ในการสร้าง Bar Chart
class DailyChartWidget extends StatefulWidget {
  final List<DailySummary> dailySummaries; // ข้อมูลสรุปรายรับรายจ่ายรายวัน

  const DailyChartWidget({
    Key? key,
    required this.dailySummaries,
  }) : super(key: key);

  @override
  State<DailyChartWidget> createState() => _DailyChartWidgetState();
}

/// State class สำหรับ DailyChartWidget
/// จัดการการสร้าง Bar Chart และ Animation
class _DailyChartWidgetState extends State<DailyChartWidget>
    with TickerProviderStateMixin {
  late AnimationController _animationController; // ควบคุม Animation
  late Animation<double> _animation; // Animation สำหรับกราฟ

  @override
  void initState() {
    super.initState();
    // ตั้งค่า Animation Controller
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000), // ระยะเวลา 2 วินาที
      vsync: this,
    );
    // ตั้งค่า Animation curve
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
    _animationController.forward(); // เริ่ม Animation
  }

  @override
  void dispose() {
    _animationController.dispose(); // ล้าง Animation Controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Daily Income vs Expense',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '7 Days',
                    style: TextStyle(
                      color: Colors.blue[700],
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 300,
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: _getMaxValue() * 1.2,
                      barTouchData: BarTouchData(
                        enabled: true,
                        touchTooltipData: BarTouchTooltipData(
                          tooltipBgColor: Colors.black87,
                          getTooltipItem: (group, groupIndex, rod, rodIndex) {
                            final summary = widget.dailySummaries[group.x.toInt()];
                            final isIncome = rodIndex == 0;
                            final amount = isIncome ? summary.totalIncome : summary.totalExpense;
                            final label = isIncome ? 'Income' : 'Expense';
                            
                            return BarTooltipItem(
                              '${summary.dayName} ${summary.formattedDate}\n$label: ฿${amount.toStringAsFixed(0)}',
                              const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            );
                          },
                        ),
                      ),
                      titlesData: FlTitlesData(
                        show: true,
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 60,
                            getTitlesWidget: (value, meta) {
                              if (value.toInt() < widget.dailySummaries.length) {
                                final summary = widget.dailySummaries[value.toInt()];
                                return SizedBox(
                                  height: 50,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        summary.dayName,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        summary.formattedDate,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 9,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }
                              return const SizedBox(height: 50);
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 50,
                            interval: 2000,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                '฿${(value / 1000).toInt()}k',
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      borderData: FlBorderData(show: false),
                      barGroups: widget.dailySummaries.asMap().entries.map((entry) {
                        final index = entry.key;
                        final summary = entry.value;
                        
                        return BarChartGroupData(
                          x: index,
                          barRods: [
                            // Income bar
                            BarChartRodData(
                              toY: summary.totalIncome * _animation.value,
                              color: Colors.green,
                              width: 16,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(4),
                                topRight: Radius.circular(4),
                              ),
                            ),
                            // Expense bar
                            BarChartRodData(
                              toY: summary.totalExpense * _animation.value,
                              color: Colors.red,
                              width: 16,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(4),
                                topRight: Radius.circular(4),
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLegendItem('Income', Colors.green, Icons.trending_up),
                _buildLegendItem('Expense', Colors.red, Icons.trending_down),
              ],
            ),
            const SizedBox(height: 16),
            _buildSummaryStats(),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color, IconData icon) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryStats() {
    final totalIncome = widget.dailySummaries.fold(0.0, (sum, day) => sum + day.totalIncome);
    final totalExpense = widget.dailySummaries.fold(0.0, (sum, day) => sum + day.totalExpense);
    final netBalance = totalIncome - totalExpense;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            'Total Income',
            '฿${totalIncome.toStringAsFixed(0)}',
            Colors.green,
            Icons.account_balance_wallet,
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.grey[300],
          ),
          _buildStatItem(
            'Total Expense',
            '฿${totalExpense.toStringAsFixed(0)}',
            Colors.red,
            Icons.shopping_cart,
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.grey[300],
          ),
          _buildStatItem(
            'Net Balance',
            '฿${netBalance.toStringAsFixed(0)}',
            netBalance >= 0 ? Colors.green : Colors.red,
            netBalance >= 0 ? Icons.trending_up : Icons.trending_down,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  double _getMaxValue() {
    double maxValue = 0;
    for (final summary in widget.dailySummaries) {
      maxValue = maxValue > summary.totalIncome ? maxValue : summary.totalIncome;
      maxValue = maxValue > summary.totalExpense ? maxValue : summary.totalExpense;
    }
    return maxValue;
  }
}
