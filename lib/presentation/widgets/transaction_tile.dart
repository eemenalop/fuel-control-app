import 'package:flutter/material.dart';
import 'package:fuel_control_app/core/utils/currency_formatter.dart';
import 'package:fuel_control_app/core/utils/date_helper.dart';
import 'package:fuel_control_app/domain/entities/transaction.dart';
import 'package:fuel_control_app/domain/entities/transaction_type.dart';

class TransactionTile extends StatelessWidget {
  final Transaction transaction;
  final VoidCallback? onTap;

  const TransactionTile({
    super.key,
    required this.transaction,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isExpense = transaction.type == TransactionType.expense;
    final icon = isExpense ? Icons.local_gas_station : Icons.add_circle;
    final iconColor = isExpense ? Colors.red : Colors.green;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: iconColor.withOpacity(0.1),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          isExpense
              ? transaction.gasStationName ?? 'Fuel Expense'
              : 'Manual Refill',
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(DateHelper.formatDateTime(transaction.dateTime)),
            if (isExpense && transaction.gallons != null)
              Text('${transaction.gallons!.toStringAsFixed(2)} gal'),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${isExpense ? '-' : '+'}${CurrencyFormatter.format(transaction.amount)}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: iconColor,
                fontSize: 16,
              ),
            ),
            if (isExpense && transaction.fuelType != null)
              Text(
                transaction.fuelType!.displayName,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
          ],
        ),
      ),
    );
  }
}
