
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ProgressChart extends StatelessWidget {
  final double value;
  final double total;
  final String label;
  final Color? color;

  const ProgressChart({
    super.key,
    required this.value,
    required this.total,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final double percentage = total > 0 ? (value / total) * 100 : 0;
    final chartColor = color ?? AppTheme.primaryColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            Text(
              '${percentage.toStringAsFixed(1)}%',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: chartColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Container(
              height: 8,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Container(
              height: 8,
              width: (MediaQuery.of(context).size.width - 48) * (percentage / 100),
              decoration: BoxDecoration(
                color: chartColor,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Spent: ${_formatNumber(value)}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
            Text(
              'Budget: ${_formatNumber(total)}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _formatNumber(double number) {
    if (number >= 10000000) {
      return '${(number / 10000000).toStringAsFixed(1)} Cr';
    } else if (number >= 100000) {
      return '${(number / 100000).toStringAsFixed(1)} L';
    }
    return number.toStringAsFixed(0);
  }
}