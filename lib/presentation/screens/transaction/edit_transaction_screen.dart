import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuel_control_app/core/constants/app_constants.dart';
import 'package:fuel_control_app/domain/entities/fuel_type.dart';
import 'package:fuel_control_app/domain/entities/transaction.dart';
import 'package:fuel_control_app/domain/entities/transaction_type.dart';
import 'package:fuel_control_app/presentation/providers/card_provider.dart';
import 'package:fuel_control_app/presentation/providers/providers.dart';
import 'package:fuel_control_app/presentation/providers/transaction_provider.dart';

class EditTransactionScreen extends ConsumerStatefulWidget {
  final Transaction transaction;

  const EditTransactionScreen({
    super.key,
    required this.transaction,
  });

  @override
  ConsumerState<EditTransactionScreen> createState() => _EditTransactionScreenState();
}

class _EditTransactionScreenState extends ConsumerState<EditTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountController;
  late final TextEditingController _gallonsController;
  late final TextEditingController _gasStationController;
  late final TextEditingController _notesController;
  late FuelType _selectedFuelType;
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(
      text: widget.transaction.amount.toStringAsFixed(2),
    );
    _gallonsController = TextEditingController(
      text: widget.transaction.gallons?.toStringAsFixed(2) ?? '',
    );
    _gasStationController = TextEditingController(
      text: widget.transaction.gasStationName ?? '',
    );
    _notesController = TextEditingController(
      text: widget.transaction.notes ?? '',
    );
    _selectedFuelType = widget.transaction.fuelType ?? FuelType.regular;
    _selectedDate = DateTime(
      widget.transaction.dateTime.year,
      widget.transaction.dateTime.month,
      widget.transaction.dateTime.day,
    );
    _selectedTime = TimeOfDay(
      hour: widget.transaction.dateTime.hour,
      minute: widget.transaction.dateTime.minute,
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _gallonsController.dispose();
    _gasStationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _calculatePricePerGallon() {
    final amount = double.tryParse(_amountController.text);
    final gallons = double.tryParse(_gallonsController.text);

    if (amount != null && gallons != null && gallons > 0) {
      final pricePerGallon = amount / gallons;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Price per gallon: ${AppConstants.currency}${pricePerGallon.toStringAsFixed(2)}',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _updateTransaction() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final updateTransaction = ref.read(updateTransactionProvider);
      final dateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );
      
      if (widget.transaction.type == TransactionType.expense) {
        await updateTransaction(
          oldTransaction: widget.transaction,
          amount: double.parse(_amountController.text),
          gallons: double.parse(_gallonsController.text),
          fuelType: _selectedFuelType,
          gasStationName: _gasStationController.text.trim().isEmpty
              ? null
              : _gasStationController.text.trim(),
          notes: _notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim(),
          dateTime: dateTime,
        );
      } else {
        await updateTransaction(
          oldTransaction: widget.transaction,
          amount: double.parse(_amountController.text),
          notes: _notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim(),
          dateTime: dateTime,
        );
      }

      if (mounted) {
        refreshCard(ref);
        refreshTransactions(ref);
        Navigator.of(context).pop();
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Transaction updated successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isExpense = widget.transaction.type == TransactionType.expense;

    return Scaffold(
      appBar: AppBar(
        title: Text(isExpense ? 'Edit Expense' : 'Edit Refill'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today),
                title: const Text('Date'),
                subtitle: Text(
                  '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) {
                    setState(() => _selectedDate = date);
                  }
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.access_time),
                title: const Text('Time'),
                subtitle: Text(_selectedTime.format(context)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: _selectedTime,
                  );
                  if (time != null) {
                    setState(() => _selectedTime = time);
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amountController,
                decoration: InputDecoration(
                  labelText: 'Amount (${AppConstants.currency})',
                  prefixIcon: const Icon(Icons.attach_money),
                ),
                keyboardType: TextInputType.number,
                onChanged: (_) => isExpense ? _calculatePricePerGallon() : null,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter an amount';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return 'Please enter a valid amount';
                  }
                  return null;
                },
              ),
              if (isExpense) ...[
                const SizedBox(height: 16),
                TextFormField(
                  controller: _gallonsController,
                  decoration: InputDecoration(
                    labelText: 'Gallons (${AppConstants.volumeUnit})',
                    prefixIcon: const Icon(Icons.local_gas_station),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (_) => _calculatePricePerGallon(),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter gallons';
                    }
                    final gallons = double.tryParse(value);
                    if (gallons == null || gallons <= 0) {
                      return 'Please enter valid gallons';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<FuelType>(
                  value: _selectedFuelType,
                  decoration: const InputDecoration(
                    labelText: 'Fuel Type',
                    prefixIcon: Icon(Icons.oil_barrel),
                  ),
                  items: FuelType.values
                      .map((type) => DropdownMenuItem(
                            value: type,
                            child: Text(type.displayName),
                          ))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedFuelType = value);
                    }
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _gasStationController,
                  decoration: const InputDecoration(
                    labelText: 'Gas Station (Optional)',
                    hintText: 'Shell, Texaco, etc.',
                    prefixIcon: Icon(Icons.place),
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
              ],
              const SizedBox(height: 16),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (Optional)',
                  hintText: 'Additional information',
                  prefixIcon: Icon(Icons.note),
                ),
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _updateTransaction,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text(
                        'Update Transaction',
                        style: TextStyle(fontSize: 16),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
