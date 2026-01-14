import 'package:fuel_control_app/domain/entities/card.dart';
import 'package:fuel_control_app/domain/repositories/card_repository.dart';

class UpdateCard {
  final CardRepository repository;

  UpdateCard(this.repository);

  Future<void> call(Card card) async {
    await repository.updateCard(card);
  }
}
