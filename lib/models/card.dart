import 'package:flutter/material.dart';

enum CardType {
  debit,
  credit,
  prepaid,
}

enum CardStatus {
  active,
  blocked,
  expired,
  pending,
}

extension CardTypeExtension on CardType {
  String get displayName {
    switch (this) {
      case CardType.debit:
        return 'Debit Card';
      case CardType.credit:
        return 'Credit Card';
      case CardType.prepaid:
        return 'Prepaid Card';
    }
  }

  Color get color {
    switch (this) {
      case CardType.debit:
        return const Color(0xFF6366F1);
      case CardType.credit:
        return const Color(0xFFEF4444);
      case CardType.prepaid:
        return const Color(0xFF10B981);
    }
  }
}

extension CardStatusExtension on CardStatus {
  String get displayName {
    switch (this) {
      case CardStatus.active:
        return 'Active';
      case CardStatus.blocked:
        return 'Blocked';
      case CardStatus.expired:
        return 'Expired';
      case CardStatus.pending:
        return 'Pending';
    }
  }

  Color get color {
    switch (this) {
      case CardStatus.active:
        return Colors.green;
      case CardStatus.blocked:
        return Colors.red;
      case CardStatus.expired:
        return Colors.orange;
      case CardStatus.pending:
        return Colors.yellow;
    }
  }
}

class Card {
  final String id;
  final String name;
  final CardType type;
  final String cardNumber;
  final String expiryDate;
  final String cvv;
  final String accountId;
  final CardStatus status;
  final double creditLimit;
  final double availableBalance;
  final String? cardholderName;
  final DateTime issuedAt;
  final DateTime? expiresAt;

  const Card({
    required this.id,
    required this.name,
    required this.type,
    required this.cardNumber,
    required this.expiryDate,
    required this.cvv,
    required this.accountId,
    required this.status,
    required this.creditLimit,
    required this.availableBalance,
    this.cardholderName,
    required this.issuedAt,
    this.expiresAt,
  });

  String get maskedCardNumber {
    if (cardNumber.length < 16) return cardNumber;
    return '${cardNumber.substring(0, 4)} **** **** ${cardNumber.substring(12)}';
  }

  String get cardBrand {
    if (cardNumber.startsWith('4')) return 'Visa';
    if (cardNumber.startsWith('5') || cardNumber.startsWith('2'))
      return 'Mastercard';
    if (cardNumber.startsWith('3')) return 'American Express';
    return 'Unknown';
  }

  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  bool get isActive => status == CardStatus.active && !isExpired;

  double get utilizationRate =>
      creditLimit > 0 ? (availableBalance / creditLimit) * 100 : 0;

  String get formattedCreditLimit => '\$${creditLimit.toStringAsFixed(2)}';

  String get formattedAvailableBalance =>
      '\$${availableBalance.toStringAsFixed(2)}';

  @override
  String toString() {
    return 'Card(id: $id, name: $name, type: $type, maskedNumber: ${maskedCardNumber})';
  }

  Card copyWith({
    String? id,
    String? name,
    CardType? type,
    String? cardNumber,
    String? expiryDate,
    String? cvv,
    String? accountId,
    CardStatus? status,
    double? creditLimit,
    double? availableBalance,
    String? cardholderName,
    DateTime? issuedAt,
    DateTime? expiresAt,
  }) {
    return Card(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      cardNumber: cardNumber ?? this.cardNumber,
      expiryDate: expiryDate ?? this.expiryDate,
      cvv: cvv ?? this.cvv,
      accountId: accountId ?? this.accountId,
      status: status ?? this.status,
      creditLimit: creditLimit ?? this.creditLimit,
      availableBalance: availableBalance ?? this.availableBalance,
      cardholderName: cardholderName ?? this.cardholderName,
      issuedAt: issuedAt ?? this.issuedAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
