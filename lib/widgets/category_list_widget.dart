import 'package:flutter/material.dart';
import '../models/expense_model.dart';

/// CategoryListWidget - Widget สำหรับแสดงรายการรายจ่ายตามหมวดหมู่
/// แสดงข้อมูลสรุปของแต่ละหมวดหมู่พร้อมไอคอนและสี
class CategoryListWidget extends StatelessWidget {
  final List<CategorySummary> categorySummaries; // ข้อมูลสรุปรายจ่ายตามหมวดหมู่

  const CategoryListWidget({
    Key? key,
    required this.categorySummaries,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4, // เงาของ Card
      margin: const EdgeInsets.all(16), // ระยะห่างรอบๆ Card
      child: Padding(
        padding: const EdgeInsets.all(16), // ระยะห่างภายใน Card
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // จัดตำแหน่งชิดซ้าย
          children: [
            // หัวข้อและจำนวนหมวดหมู่
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Expense by Category',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // แสดงจำนวนหมวดหมู่
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.purple.withOpacity(0.1), // สีพื้นหลัง
                    borderRadius: BorderRadius.circular(20), // มุมโค้ง
                  ),
                  child: Text(
                    '${categorySummaries.length} Categories',
                    style: TextStyle(
                      color: Colors.purple[700],
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20), // ระยะห่าง
            // สร้างรายการหมวดหมู่
            ...categorySummaries.map((category) => _buildCategoryItem(category)).toList(),
            const SizedBox(height: 16), // ระยะห่าง
            _buildTotalExpense(), // แสดงยอดรวม
          ],
        ),
      ),
    );
  }

  /// สร้างรายการหมวดหมู่แต่ละรายการ
  /// แสดงไอคอน, ชื่อ, จำนวนรายการ, ยอดเงิน และเปอร์เซ็นต์
  Widget _buildCategoryItem(CategorySummary category) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16), // ระยะห่างด้านล่าง
      child: Column(
        children: [
          Row(
            children: [
              // ไอคอนหมวดหมู่
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: category.categoryColor.withOpacity(0.1), // สีพื้นหลังไอคอน
                  borderRadius: BorderRadius.circular(8), // มุมโค้ง
                ),
                child: Icon(
                  category.categoryIcon,
                  color: category.categoryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12), // ระยะห่าง
              // ข้อมูลหมวดหมู่
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.categoryName, // ชื่อหมวดหมู่
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${category.transactionCount} transactions', // จำนวนรายการ
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              // ยอดเงินและเปอร์เซ็นต์
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '฿${category.totalAmount.toStringAsFixed(0)}', // ยอดเงิน
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    '${category.percentage.toStringAsFixed(1)}%', // เปอร์เซ็นต์
                    style: TextStyle(
                      fontSize: 12,
                      color: category.categoryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8), // ระยะห่าง
          // แถบความคืบหน้าแสดงเปอร์เซ็นต์
          ClipRRect(
            borderRadius: BorderRadius.circular(4), // มุมโค้ง
            child: LinearProgressIndicator(
              value: category.percentage / 100, // ค่าความคืบหน้า
              backgroundColor: Colors.grey[200], // สีพื้นหลัง
              valueColor: AlwaysStoppedAnimation<Color>(category.categoryColor), // สีแถบ
              minHeight: 6, // ความสูงขั้นต่ำ
            ),
          ),
        ],
      ),
    );
  }

  /// สร้างส่วนแสดงยอดรวมรายจ่าย
  /// คิดยอดรวมจากทุกหมวดหมู่
  Widget _buildTotalExpense() {
    final totalExpense = categorySummaries.fold(0.0, (sum, category) => sum + category.totalAmount);
    
    return Container(
      padding: const EdgeInsets.all(16), // ระยะห่างภายใน
      decoration: BoxDecoration(
        gradient: LinearGradient( // ไล่สีพื้นหลัง
          colors: [Colors.purple[50]!, Colors.blue[50]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12), // มุมโค้ง
        border: Border.all(color: Colors.purple.withOpacity(0.2)), // ขอบ
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total Expense', // ข้อความยอดรวม
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '฿${totalExpense.toStringAsFixed(0)}', // ยอดรวม
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          // ไอคอนกระเป๋าเงิน
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.purple.withOpacity(0.1), // สีพื้นหลังไอคอน
              borderRadius: BorderRadius.circular(8), // มุมโค้ง
            ),
            child: const Icon(
              Icons.account_balance_wallet,
              color: Colors.purple,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
