import 'package:fuel_control_app/domain/entities/card.dart';

abstract class CardRepository {
  Future<Card?> getActiveCard();
  Future<Card?> getCardById(String id);
  Future<String> createCard(Card card);
  Future<void> updateCard(Card card);
  Future<void> deleteCard(String id);
  Future<List<Card>> getAllCards();
}
