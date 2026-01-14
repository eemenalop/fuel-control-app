import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuel_control_app/domain/entities/transaction.dart';
import 'package:fuel_control_app/presentation/providers/providers.dart';

final transactionsProvider = FutureProvider.family<List<Transaction>, String>(
  (ref, cardId) async {
    final getTransactions = ref.watch(getTransactionsProvider);
    return await getTransactions(cardId);
  },
);

final transactionRefreshProvider = StateProvider<int>((ref) => 0);

void refreshTransactions(WidgetRef ref) {
  ref.read(transactionRefreshProvider.notifier).state++;
  ref.invalidate(transactionsProvider);
}
