import 'package:fuel_control_app/domain/entities/card.dart';
import 'package:fuel_control_app/domain/repositories/card_repository.dart';

class RenewCardBalance {
  final CardRepository repository;

  RenewCardBalance(this.repository);

  Future<void> call(Card card) async {
    final now = DateTime.now();
    final lastRenewal = card.lastRenewalDate ?? card.createdAt;
    
    final shouldRenew = _shouldRenewBalance(
      lastRenewal: lastRenewal,
      renewalDay: card.renewalDay,
      currentDate: now,
    );

    if (shouldRenew) {
      final renewedCard = card.copyWith(
        currentBalance: card.baseAmount,
        lastRenewalDate: now,
      );
      await repository.updateCard(renewedCard);
    }
  }

  bool _shouldRenewBalance({
    required DateTime lastRenewal,
    required int renewalDay,
    required DateTime currentDate,
  }) {
    final lastRenewalMonth = DateTime(lastRenewal.year, lastRenewal.month);
    final currentMonth = DateTime(currentDate.year, currentDate.month);

    // If we're in a different month and past the renewal day
    if (currentMonth.isAfter(lastRenewalMonth) && currentDate.day >= renewalDay) {
      return true;
    }

    // If we're in the same month but haven't renewed yet and past the renewal day
    if (currentMonth == lastRenewalMonth && 
        currentDate.day >= renewalDay && 
        lastRenewal.day < renewalDay) {
      return true;
    }

    return false;
  }
}
