import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuel_control_app/core/utils/currency_formatter.dart';
import 'package:fuel_control_app/core/utils/date_helper.dart';
import 'package:fuel_control_app/domain/entities/transaction.dart';
import 'package:fuel_control_app/domain/entities/transaction_type.dart';
import 'package:fuel_control_app/presentation/providers/card_provider.dart';
import 'package:fuel_control_app/presentation/providers/providers.dart';
import 'package:fuel_control_app/presentation/providers/transaction_provider.dart';
import 'package:fuel_control_app/presentation/screens/transaction/edit_transaction_screen.dart';

class TransactionDetailsScreen extends ConsumerWidget {
  final Transaction transaction;

  const TransactionDetailsScreen({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isExpense = transaction.type == TransactionType.expense;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => EditTransactionScreen(
                    transaction: transaction,
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _showDeleteDialog(context, ref),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Icon(
                    isExpense ? Icons.local_gas_station : Icons.add_circle,
                    size: 64,
                    color: isExpense ? Colors.red : Colors.green,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isExpense ? 'Fuel Expense' : 'Manual Refill',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${isExpense ? '-' : '+'}${CurrencyFormatter.format(transaction.amount)}',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isExpense ? Colors.red : Colors.green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _DetailRow(
              label: 'Date',
              value: DateHelper.formatDate(transaction.dateTime),
            ),
            _DetailRow(
              label: 'Time',
              value: DateHelper.formatTime(transaction.dateTime),
            ),
            if (isExpense) ...[
              const Divider(height: 32),
              _DetailRow(
                label: 'Gallons',
                value: '${transaction.gallons?.toStringAsFixed(2)} gal',
              ),
              if (transaction.pricePerGallon != null)
                _DetailRow(
                  label: 'Price per Gallon',
                  value: CurrencyFormatter.format(transaction.pricePerGallon!),
                ),
              _DetailRow(
                label: 'Fuel Type',
                value: transaction.fuelType?.displayName ?? 'N/A',
              ),
              if (transaction.gasStationName != null)
                _DetailRow(
                  label: 'Gas Station',
                  value: transaction.gasStationName!,
                ),
            ],
            if (transaction.notes != null && transaction.notes!.isNotEmpty) ...[
              const Divider(height: 32),
              const Text(
                'Notes',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                transaction.notes!,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Transaction'),
        content: const Text('Are you sure you want to delete this transaction?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              try {
                final deleteTransaction = ref.read(deleteTransactionProvider);
                await deleteTransaction(transaction.id!);
                
                refreshCard(ref);
                refreshTransactions(ref);
                
                if (context.mounted) {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Transaction deleted')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: ${e.toString()}')),
                  );
                }
              }
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
