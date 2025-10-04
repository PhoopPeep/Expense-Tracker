import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/expense_model.dart';

/// DailyChartWidget - Widget สำหรับแสดงกราฟรายรับรายจ่ายรายวัน
/// 
/// Widget นี้ใช้ fl_chart library ในการสร้าง Bar Chart แบบ Interactive
/// แสดงข้อมูลรายรับและรายจ่ายของแต่ละวันในรูปแบบกราฟแท่ง
/// 
/// Features:
/// - แสดงกราฟแท่งรายรับ (สีเขียว) และรายจ่าย (สีแดง) เปรียบเทียบกัน
/// - มี Animation เมื่อโหลดข้อมูล
/// - แสดง Tooltip เมื่อแตะที่กราฟ
/// - มี Legend อธิบายสีของแต่ละประเภท
/// - แสดงสรุปยอดรวมรายรับ รายจ่าย และยอดคงเหลือ
/// 
/// Parameters:
/// - dailySummaries: ข้อมูลสรุปรายรับรายจ่ายรายวัน 7 วันล่าสุด
class DailyChartWidget extends StatefulWidget {
  /// ข้อมูลสรุปรายรับรายจ่ายรายวัน
  /// ประกอบด้วย totalIncome, totalExpense และวันที่ของแต่ละวัน
  final List<DailySummary> dailySummaries;

  const DailyChartWidget({
    Key? key,
    required this.dailySummaries,
  }) : super(key: key);

  @override
  State<DailyChartWidget> createState() => _DailyChartWidgetState();
}

/// State class สำหรับ DailyChartWidget
/// 
/// จัดการการสร้าง Bar Chart และ Animation
/// ใช้ TickerProviderStateMixin เพื่อควบคุม Animation
class _DailyChartWidgetState extends State<DailyChartWidget>
    with TickerProviderStateMixin {
  
  /// Animation Controller สำหรับควบคุมการเคลื่อนไหวของกราฟ
  /// ใช้สำหรับสร้างเอฟเฟกต์ของกราฟเมื่อโหลดข้อมูล
  late AnimationController _animationController;
  
  /// Animation สำหรับกราฟ
  /// ค่าจะเปลี่ยนจาก 0 ถึง 1 เพื่อสร้างเอฟเฟกต์การของกราฟ
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    
    // ตั้งค่า Animation Controller
    // ระยะเวลา 2 วินาที เพื่อให้กราฟของรวดเร็ว
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    // ตั้งค่า Animation curve
    // ใช้ easeOutCubic เพื่อให้การเคลื่อนไหวดูรวดเร็ว
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
    
    // เริ่ม Animation ทันทีเมื่อ widget ถูกสร้าง
    _animationController.forward();
  }

  @override
  void dispose() {
    // ล้าง Animation Controller
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16), // ระยะห่างรอบๆ widget
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // จัดตำแหน่งชิดซ้าย
        children: [
            // หัวข้อและข้อมูลระยะเวลา
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // แยกหัวข้อและระยะเวลา
              children: [
                // หัวข้อหลักของกราฟ
                Text(
                  'Daily Income vs Expense',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold, // ตัวหนา
                  ),
                ),
                // แสดงระยะเวลาที่แสดงข้อมูล (7 วัน)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1), // พื้นหลังสีฟ้าอ่อน
                    borderRadius: BorderRadius.circular(20), // มุมโค้ง
                  ),
                  child: Text(
                    '7 Days',
                    style: TextStyle(
                      color: Colors.blue[700], // สีฟ้าเข้ม
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20), // ระยะห่างระหว่างหัวข้อและกราฟ
            
            // พื้นที่สำหรับกราฟแท่ง
            SizedBox(
              height: 300, // ความสูงของกราฟ
              child: AnimatedBuilder(
                animation: _animation, // ใช้ animation ที่ตั้งค่าไว้
                builder: (context, child) {
                  // สร้าง Bar Chart ด้วย fl_chart library
                  return BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround, // จัดระยะห่างระหว่างแท่ง
                      maxY: _getMaxValue() * 1.2, // ค่าสูงสุดของแกน Y (เพิ่ม 20% เพื่อความสวยงาม)
                      
                      // การตั้งค่าการแตะและ Tooltip
                      barTouchData: BarTouchData(
                        enabled: true, // เปิดใช้งานการแตะ
                        touchTooltipData: BarTouchTooltipData(
                          tooltipBgColor: Colors.black87, // สีพื้นหลังของ tooltip
                          getTooltipItem: (group, groupIndex, rod, rodIndex) {
                            // ดึงข้อมูลของวันนั้นๆ
                            final summary = widget.dailySummaries[group.x.toInt()];
                            final isIncome = rodIndex == 0; // ตรวจสอบว่าเป็นรายรับหรือไม่
                            final amount = isIncome ? summary.totalIncome : summary.totalExpense;
                            final label = isIncome ? 'Income' : 'Expense';
                            
                            // สร้าง tooltip แสดงข้อมูล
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
                      // การตั้งค่าชื่อแกนและป้ายกำกับ
                      titlesData: FlTitlesData(
                        show: true, // แสดงป้ายกำกับทั้งหมด
                        
                        // แกนขวา - ไม่แสดงป้ายกำกับ
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        
                        // แกนบน - ไม่แสดงป้ายกำกับ
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        
                        // แกนล่าง - แสดงชื่อวันและวันที่
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true, // แสดงป้ายกำกับ
                            reservedSize: 60, // ระยะห่างสำหรับป้ายกำกับ
                            getTitlesWidget: (value, meta) {
                              // ตรวจสอบว่ามีข้อมูลสำหรับวันนั้นหรือไม่
                              if (value.toInt() < widget.dailySummaries.length) {
                                final summary = widget.dailySummaries[value.toInt()];
                                return SizedBox(
                                  height: 50, // ความสูงของป้ายกำกับ
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // แสดงชื่อวัน (Mon, Tue, etc.)
                                      Text(
                                        summary.dayName,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 2), // ระยะห่างเล็กน้อย
                                      // แสดงวันที่ (DD/MM)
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
                              // ถ้าไม่มีข้อมูล ให้แสดงพื้นที่ว่าง
                              return const SizedBox(height: 50);
                            },
                          ),
                        ),
                        
                        // แกนซ้าย - แสดงยอดเงิน
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true, // แสดงป้ายกำกับ
                            reservedSize: 50, // ระยะห่างสำหรับป้ายกำกับ
                            interval: 2000, // ระยะห่างระหว่างป้ายกำกับ (2000 บาท)
                            getTitlesWidget: (value, meta) {
                              // แปลงยอดเงินเป็นรูปแบบ k (พัน)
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
                      // ไม่แสดงขอบกราฟ
                      borderData: FlBorderData(show: false),
                      
                      // สร้างกลุ่มแท่งกราฟสำหรับแต่ละวัน
                      barGroups: widget.dailySummaries.asMap().entries.map((entry) {
                        final index = entry.key; // ดัชนีของวัน (0-6)
                        final summary = entry.value; // ข้อมูลสรุปของวันนั้น
                        
                        return BarChartGroupData(
                          x: index, // ตำแหน่งบนแกน X
                          barRods: [
                            // แท่งรายรับ (สีเขียว)
                            BarChartRodData(
                              toY: summary.totalIncome * _animation.value, // ความสูงปรับตาม animation
                              color: Colors.green, // สีเขียว
                              width: 16, // ความกว้างของแท่ง
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(4), // มุมโค้งบนซ้าย
                                topRight: Radius.circular(4), // มุมโค้งบนขวา
                              ),
                            ),
                            // แท่งรายจ่าย (สีแดง)
                            BarChartRodData(
                              toY: summary.totalExpense * _animation.value, // ความสูงปรับตาม animation
                              color: Colors.red, // สีแดง
                              width: 16, // ความกว้างของแท่ง
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(4), // มุมโค้งบนซ้าย
                                topRight: Radius.circular(4), // มุมโค้งบนขวา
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
            const SizedBox(height: 20), // ระยะห่างระหว่างกราฟและ legend
            
            // แสดง legend อธิบายสีของแต่ละประเภท
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly, // แยก legend อย่างเท่าเทียม
              children: [
                // Legend สำหรับรายรับ
                _buildLegendItem('Income', Colors.green, Icons.trending_up),
                // Legend สำหรับรายจ่าย
                _buildLegendItem('Expense', Colors.red, Icons.trending_down),
              ],
            ),
            
            const SizedBox(height: 16), // ระยะห่างระหว่าง legend และ summary stats
            
            // แสดงสรุปยอดรวมรายรับ รายจ่าย และยอดคงเหลือ
            _buildSummaryStats(),
          ],
        ),
    );
  }

  /// สร้างรายการ legend สำหรับแต่ละประเภท
  /// 
  /// แสดงสี่เหลี่ยมสี, ไอคอน และข้อความอธิบาย
  /// ใช้สำหรับอธิบายสีของแท่งกราฟแต่ละประเภท
  Widget _buildLegendItem(String label, Color color, IconData icon) {
    return Row(
      mainAxisSize: MainAxisSize.min, // ขนาดตามเนื้อหา
      children: [
        // สี่เหลี่ยมสีแสดงประเภท
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color, // สีตามประเภท
            borderRadius: BorderRadius.circular(2), // มุมโค้งเล็กน้อย
          ),
        ),
        const SizedBox(width: 8), // ระยะห่าง
        // ไอคอนแสดงประเภท
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 4), // ระยะห่าง
        // ข้อความอธิบาย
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
