import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuel_control_app/domain/entities/card.dart';
import 'package:fuel_control_app/presentation/providers/providers.dart';

final activeCardProvider = FutureProvider<Card?>((ref) async {
  final getActiveCard = ref.watch(getActiveCardProvider);
  final renewCardBalance = ref.watch(renewCardBalanceProvider);
  
  final card = await getActiveCard();
  
  if (card != null) {
    await renewCardBalance(card);
    return await getActiveCard();
  }
  
  return null;
});

final cardRefreshProvider = StateProvider<int>((ref) => 0);

void refreshCard(WidgetRef ref) {
  ref.read(cardRefreshProvider.notifier).state++;
  ref.invalidate(activeCardProvider);
}
