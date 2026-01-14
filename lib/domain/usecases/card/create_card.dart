import 'package:fuel_control_app/domain/entities/card.dart';
import 'package:fuel_control_app/domain/repositories/card_repository.dart';

class CreateCard {
  final CardRepository repository;

  CreateCard(this.repository);

  Future<String> call({
    required String name,
    required double baseAmount,
    required int renewalDay,
  }) async {
    final card = Card(
      name: name,
      baseAmount: baseAmount,
      currentBalance: baseAmount,
      renewalDay: renewalDay,
      createdAt: DateTime.now(),
      lastRenewalDate: DateTime.now(),
      isActive: true,
    );

    return await repository.createCard(card);
  }
}
