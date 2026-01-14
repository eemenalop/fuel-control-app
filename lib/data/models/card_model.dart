import 'package:fuel_control_app/domain/entities/card.dart';

class CardModel extends Card {
  CardModel({
    super.id,
    required super.name,
    required super.baseAmount,
    required super.currentBalance,
    required super.renewalDay,
    required super.createdAt,
    super.lastRenewalDate,
    super.isActive,
  });

  factory CardModel.fromEntity(Card card) {
    return CardModel(
      id: card.id,
      name: card.name,
      baseAmount: card.baseAmount,
      currentBalance: card.currentBalance,
      renewalDay: card.renewalDay,
      createdAt: card.createdAt,
      lastRenewalDate: card.lastRenewalDate,
      isActive: card.isActive,
    );
  }

  factory CardModel.fromMap(Map<String, dynamic> map) {
    return CardModel(
      id: map['id'] as String?,
      name: map['name'] as String,
      baseAmount: map['base_amount'] as double,
      currentBalance: map['current_balance'] as double,
      renewalDay: map['renewal_day'] as int,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
      lastRenewalDate: map['last_renewal_date'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['last_renewal_date'] as int)
          : null,
      isActive: map['is_active'] == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'base_amount': baseAmount,
      'current_balance': currentBalance,
      'renewal_day': renewalDay,
      'created_at': createdAt.millisecondsSinceEpoch,
      'last_renewal_date': lastRenewalDate?.millisecondsSinceEpoch,
      'is_active': isActive ? 1 : 0,
    };
  }

  Card toEntity() {
    return Card(
      id: id,
      name: name,
      baseAmount: baseAmount,
      currentBalance: currentBalance,
      renewalDay: renewalDay,
      createdAt: createdAt,
      lastRenewalDate: lastRenewalDate,
      isActive: isActive,
    );
  }
}
