## PieChartWidget Solution – Step-by-step Guide

This guide shows how to implement the pie chart parts in `lib/widgets/pie_chart_widget.dart` using `fl_chart` while keeping layout and animation intact.

### Prerequisites
- `fl_chart` is already in dependencies.
- `PieChartWidget` has `_animationController` and `_animation` set up.
- `CategorySummary` provides: `categoryName`, `categoryColor`, `categoryIcon`, `totalAmount`, `percentage`.

---

### Step 1: Add state for active/touched section
We track which slice is active (tapped/hovered) for highlighting.

```dart
int? _touchedIndex;
```

Place this inside `_PieChartWidgetState`.

---

### Step 2: Build the PieChart inside AnimatedBuilder
Replace the placeholder comment `// pie chart code here` with a real chart and interaction handling.

```dart
return PieChart(
  PieChartData(
    sectionsSpace: 2,
    centerSpaceRadius: 60,
    pieTouchData: PieTouchData(
      enabled: true,
      touchCallback: (FlTouchEvent event, pieTouchResponse) {
        final section = pieTouchResponse?.touchedSection;
        setState(() {
          if (!event.isInterestedForInteractions || section == null) {
            _touchedIndex = null;
          } else {
            _touchedIndex = section.touchedSectionIndex;
          }
        });
      },
    ),
    sections: _buildPieChartSections(),
  ),
);
```

---

### Step 3: Implement `_buildPieChartSections()`
Map your `categorySummaries` into `PieChartSectionData`. Use `_animation.value` so slices grow smoothly from 0 to the target amount.

```dart
List<PieChartSectionData> _buildPieChartSections() {
  return widget.categorySummaries.asMap().entries.map((entry) {
    final index = entry.key;
    final summary = entry.value;
    final bool isActive = _touchedIndex == index;

    final double baseRadius = 100;
    final double radius = isActive ? baseRadius + 8 : baseRadius;

    return PieChartSectionData(
      color: summary.categoryColor,
      value: summary.totalAmount * _animation.value,
      title: '${summary.percentage.toStringAsFixed(1)}%',
      radius: radius,
      titleStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      badgeWidget: _buildBadge(summary),
      badgePositionPercentageOffset: 1.3,
    );
  }).toList();
}
```

Notes:
- We do not multiply percentage by `_animation.value`, only the raw value for the visual growth.
- `isActive` increases radius when a slice is touched/hovered.

---

### Step 4: Implement `_buildBadge(...)`
Small circular icon matching the category color.

```dart
Widget _buildBadge(CategorySummary summary) {
  return Container(
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: summary.categoryColor,
      shape: BoxShape.circle,
    ),
    child: Icon(
      summary.categoryIcon,
      color: Colors.white,
      size: 16,
    ),
  );
}
```

---

### Step 5: Keep the legend unchanged
The legend below the chart should already render from `categorySummaries` and requires no changes.

---

