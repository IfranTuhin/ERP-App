import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DataService {
  static String formatCurrency(double amount, String currency) {
    if (amount >= 10000000) {
      return '${(amount / 10000000).toStringAsFixed(1)} Crore $currency';
    } else if (amount >= 100000) {
      return '${(amount / 100000).toStringAsFixed(1)} Lakh $currency';
    } else {
      return '${amount.toStringAsFixed(0)} $currency';
    }
  }

  static String formatDate(String dateString) {
    try {
      final DateTime date = DateTime.parse(dateString);
      return DateFormat('dd/MM/yyyy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  static String formatDateShort(String dateString) {
    try {
      final DateTime date = DateTime.parse(dateString);
      return DateFormat('dd MMM').format(date);
    } catch (e) {
      return dateString;
    }
  }

  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.green;
      case 'in progress':
        return Colors.orange;
      case 'pending':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  static Color getProgressColor(int progress) {
    if (progress < 30) return Colors.red;
    if (progress < 70) return Colors.orange;
    return Colors.green;
  }
}