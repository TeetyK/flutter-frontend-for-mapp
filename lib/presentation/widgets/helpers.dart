import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/transaction.dart';
import '../theme/app_theme.dart';

final NumberFormat thbFormat = NumberFormat.currency(
  locale: 'th_TH',
  symbol: '฿',
  decimalDigits: 2,
);

final DateFormat thDateFormat = DateFormat('dd/MM/yyyy HH:mm', 'th_TH');

String maskAccount(String number) {
  if (number.length < 4) return number;
  return '****${number.substring(number.length - 4)}';
}

Widget buildTransactionItem(Transaction tx) {
  final isIn = tx.isIncome;
  final color = isIn ? AppTheme.accent : AppTheme.danger;
  final icon = isIn ? Icons.arrow_downward : Icons.arrow_upward;

  return ListTile(
    leading: CircleAvatar(
      backgroundColor: color.withValues(alpha: 0.1),
      child: Icon(icon, color: color),
    ),
    title: Text(
      tx.note ?? tx.typeLabel,
      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
    ),
    subtitle: Text(thDateFormat.format(tx.createdAt)),
    trailing: Text(
      '${isIn ? '+' : '-'}${thbFormat.format(tx.amount)}',
      style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 14),
    ),
  );
}
