import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/expense_model.dart';

/// Challenge :
/// 1) Build the Pie Chart inside AnimatedBuilder
///    - Replace `// pie chart code here` with `PieChart(PieChartData(...))`.
///    - Configure sectionsSpace and centerSpaceRadius.
/// 2) Enable chart interactions
///    - Provide pieTouchData with touchCallback to detect the active section (tap/hover).
/// 3) Implement _buildPieChartSections()
///    - Return List<PieChartSectionData> from widget.categorySummaries.
///    - Use: color, value = summary.totalAmount * _animation.value, title = percentage (1 decimal), and titleStyle.
///    - Attach badgeWidget from _buildBadge(summary) and set badgePositionPercentageOffset.
/// 4) Implement _buildBadge(CategorySummary summary)
///    - Return a circular widget with background = summary.categoryColor


// class PieChartWidget extends StatefulWidget {
//   final List<CategorySummary> categorySummaries;

//   const PieChartWidget({
//     Key? key,
//     required this.categorySummaries,
//   }) : super(key: key);

//   @override
//   State<PieChartWidget> createState() => _PieChartWidgetState();
// }

// class _PieChartWidgetState extends State<PieChartWidget>
//     with TickerProviderStateMixin  {
  
//   late AnimationController _animationController;
  
//   late Animation<double> _animation;

//   @override
//   void initState() {
//     super.initState();
    
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 1500),
//       vsync: this,
//     );
    
//     _animation = Tween<double>(begin: 0, end: 1).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
//     );
    
//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16), 
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Expenses by Category',
//                   style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: Colors.blue.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     '${widget.categorySummaries.length} Categories',
//                     style: TextStyle(
//                       color: Colors.blue[700],
//                       fontWeight: FontWeight.w600,
//                       fontSize: 12,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
            
//             SizedBox(
//               height: 300,
//               child: AnimatedBuilder(
//                 animation: _animation,
//                 builder: (context, child) {
//                   // pie chart code here
//                 },
//               ),
//             ),
//             const SizedBox(height: 20),
            
//             _buildLegend(),
//           ],
//         ),
//     );
//   }

//   List<PieChartSectionData> _buildPieChartSections() {
//     // pie chart sections code here
//   }

//   Widget _buildBadge(CategorySummary summary) {
//     // badge code here
//   }

//   Widget _buildLegend() {
//     return Wrap(
//       spacing: 16,
//       runSpacing: 8,
//       children: widget.categorySummaries.map((summary) {
//         return Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 12,
//               height: 12,
//               decoration: BoxDecoration(
//                 color: summary.categoryColor,
//                 shape: BoxShape.circle,
//               ),
//             ),
//             const SizedBox(width: 8),
//             Icon(
//               summary.categoryIcon,
//               color: summary.categoryColor,
//               size: 16,
//             ),
//             const SizedBox(width: 4),
//             Text(
//               summary.categoryName,
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(width: 4),
//             Text(
//               '฿${summary.totalAmount.toStringAsFixed(0)}',
//               style: TextStyle(
//                 fontSize: 12,
//                 color: Colors.grey[600],
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         );
//       }).toList(),
//     );
//   }
// }
