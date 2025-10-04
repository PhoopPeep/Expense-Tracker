import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/expense_model.dart';

/// PieChartWidget - Widget สำหรับแสดงกราฟวงกลมรายจ่ายตามหมวดหมู่
/// 
/// Widget นี้ใช้ fl_chart library ในการสร้าง Pie Chart แบบ Interactive
/// แสดงสัดส่วนของรายจ่ายแต่ละหมวดหมู่ในรูปแบบกราฟวงกลม
/// 
/// Features:
/// - แสดงกราฟวงกลมแสดงสัดส่วนรายจ่ายตามหมวดหมู่
/// - มี Animation เมื่อโหลดข้อมูล
/// - แสดงเปอร์เซ็นต์ของแต่ละหมวดหมู่บนกราฟ
/// - มี Badge แสดงไอคอนของแต่ละหมวดหมู่
/// - มี Legend อธิบายสีและข้อมูลของแต่ละหมวดหมู่
/// - ใช้สีและไอคอนตามที่กำหนดไว้ใน CategorySummary
/// 
/// Parameters:
/// - categorySummaries: ข้อมูลสรุปรายจ่ายตามหมวดหมู่ พร้อมยอดเงินและเปอร์เซ็นต์
class PieChartWidget extends StatefulWidget {
  /// ข้อมูลสรุปรายจ่ายตามหมวดหมู่
  /// ประกอบด้วย category, totalAmount, transactionCount และ percentage
  final List<CategorySummary> categorySummaries;

  const PieChartWidget({
    Key? key,
    required this.categorySummaries,
  }) : super(key: key);

  @override
  State<PieChartWidget> createState() => _PieChartWidgetState();
}

/// State class สำหรับ PieChartWidget
/// 
/// จัดการการสร้าง Pie Chart และ Animation
/// ใช้ TickerProviderStateMixin เพื่อควบคุม Animation
class _PieChartWidgetState extends State<PieChartWidget>
    with TickerProviderStateMixin {
  
  /// Animation Controller สำหรับควบคุมการเคลื่อนไหวของกราฟวงกลม
  /// ใช้สำหรับสร้างเอฟเฟกต์การของกราฟเมื่อโหลดข้อมูล
  late AnimationController _animationController;
  
  /// Animation สำหรับกราฟวงกลม
  /// ค่าจะเปลี่ยนจาก 0 ถึง 1 เพื่อสร้างเอฟเฟกต์การของแต่ละส่วน
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    
    // ตั้งค่า Animation Controller
    // ระยะเวลา 1.5 วินาที เพื่อให้กราฟของรวดเร็ว
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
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
            // หัวข้อและจำนวนหมวดหมู่
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // แยกหัวข้อและจำนวนหมวดหมู่
              children: [
                // หัวข้อหลักของกราฟวงกลม
                Text(
                  'Expenses by Category',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold, // ตัวหนา
                  ),
                ),
                // แสดงจำนวนหมวดหมู่ที่มีข้อมูล
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1), // พื้นหลังสีฟ้าอ่อน
                    borderRadius: BorderRadius.circular(20), // มุมโค้ง
                  ),
                  child: Text(
                    '${widget.categorySummaries.length} Categories',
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
            
            // พื้นที่สำหรับกราฟวงกลม
            SizedBox(
              height: 300, // ความสูงของกราฟ
              child: AnimatedBuilder(
                animation: _animation, // ใช้ animation ที่ตั้งค่าไว้
                builder: (context, child) {
                  // สร้าง Pie Chart ด้วย fl_chart library
                  return PieChart(
                    PieChartData(
                      // การตั้งค่าการแตะ
                      pieTouchData: PieTouchData(
                        enabled: true, // เปิดใช้งานการแตะ
                        touchCallback: (FlTouchEvent event, pieTouchResponse) {
                          // Handle touch events if needed
                          // สามารถเพิ่มการจัดการการแตะได้ในอนาคต
                        },
                      ),
                      sectionsSpace: 2, // ระยะห่างระหว่างส่วน (2px)
                      centerSpaceRadius: 60, // รัศมีของช่องว่างตรงกลาง (60px)
                      sections: _buildPieChartSections(), // ส่วนต่างๆ ของกราฟวงกลม
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20), // ระยะห่างระหว่างกราฟและ legend
            
            // แสดง legend อธิบายสีและข้อมูลของแต่ละหมวดหมู่
            _buildLegend(),
          ],
        ),
    );
  }

  /// สร้างส่วนต่างๆ ของกราฟวงกลม
  /// 
  /// แปลงข้อมูล CategorySummary เป็น PieChartSectionData
  /// แต่ละส่วนจะมีสี, ขนาด, เปอร์เซ็นต์ และ badge ตามหมวดหมู่
  List<PieChartSectionData> _buildPieChartSections() {
    return widget.categorySummaries.map((summary) {
      return PieChartSectionData(
        color: summary.categoryColor, // สีตามหมวดหมู่
        value: summary.totalAmount * _animation.value, // ค่าที่ปรับตาม animation
        title: '${summary.percentage.toStringAsFixed(1)}%', // แสดงเปอร์เซ็นต์
        radius: 100, // รัศมีของส่วน
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white, // สีขาวเพื่อให้เห็นชัดบนสีเข้ม
        ),
        badgeWidget: _buildBadge(summary), // badge แสดงไอคอน
        badgePositionPercentageOffset: 1.3, // ตำแหน่งของ badge
      );
    }).toList();
  }

  /// สร้าง badge แสดงไอคอนของหมวดหมู่
  /// 
  /// สร้างวงกลมสีตามหมวดหมู่พร้อมไอคอนตรงกลาง
  /// ใช้แสดงที่ขอบของกราฟวงกลม
  Widget _buildBadge(CategorySummary summary) {
    return Container(
      padding: const EdgeInsets.all(4), // ระยะห่างรอบไอคอน
      decoration: BoxDecoration(
        color: summary.categoryColor, // สีตามหมวดหมู่
        shape: BoxShape.circle, // รูปวงกลม
      ),
      child: Icon(
        summary.categoryIcon, // ไอคอนตามหมวดหมู่
        color: Colors.white, // สีขาว
        size: 16, // ขนาดไอคอน
      ),
    );
  }

  /// สร้าง legend อธิบายสีและข้อมูลของแต่ละหมวดหมู่
  /// 
  /// แสดงรายการหมวดหมู่พร้อม:
  /// - วงกลมสีตามหมวดหมู่
  /// - ไอคอนของหมวดหมู่
  /// - ชื่อหมวดหมู่
  /// - ยอดเงินของหมวดหมู่
  Widget _buildLegend() {
    return Wrap(
      spacing: 16, // ระยะห่างแนวนอนระหว่างรายการ
      runSpacing: 8, // ระยะห่างแนวตั้งระหว่างแถว
      children: widget.categorySummaries.map((summary) {
        return Row(
          mainAxisSize: MainAxisSize.min, // ขนาดตามเนื้อหา
          children: [
            // วงกลมสีแสดงหมวดหมู่
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: summary.categoryColor, // สีตามหมวดหมู่
                shape: BoxShape.circle, // รูปวงกลม
              ),
            ),
            const SizedBox(width: 8), // ระยะห่าง
            // ไอคอนของหมวดหมู่
            Icon(
              summary.categoryIcon,
              color: summary.categoryColor, // สีตามหมวดหมู่
              size: 16,
            ),
            const SizedBox(width: 4), // ระยะห่าง
            // ชื่อหมวดหมู่
            Text(
              summary.categoryName,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 4), // ระยะห่าง
            // ยอดเงินของหมวดหมู่
            Text(
              '฿${summary.totalAmount.toStringAsFixed(0)}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600], // สีเทา
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
