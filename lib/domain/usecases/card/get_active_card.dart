import 'package:fuel_control_app/domain/entities/card.dart';
import 'package:fuel_control_app/domain/repositories/card_repository.dart';

class GetActiveCard {
  final CardRepository repository;

  GetActiveCard(this.repository);

  Future<Card?> call() async {
    return await repository.getActiveCard();
  }
}
