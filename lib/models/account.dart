import 'package:flutter/material.dart';

enum AccountType {
  checking,
  savings,
  credit,
  investment,
}

extension AccountTypeExtension on AccountType {
  String get displayName {
    switch (this) {
      case AccountType.checking:
        return 'Checking';
      case AccountType.savings:
        return 'Savings';
      case AccountType.credit:
        return 'Credit';
      case AccountType.investment:
        return 'Investment';
    }
  }

  IconData get icon {
    switch (this) {
      case AccountType.checking:
        return Icons.account_balance_wallet;
      case AccountType.savings:
        return Icons.savings;
      case AccountType.credit:
        return Icons.credit_card;
      case AccountType.investment:
        return Icons.trending_up;
    }
  }

  Color get color {
    switch (this) {
      case AccountType.checking:
        return const Color(0xFF6366F1);
      case AccountType.savings:
        return const Color(0xFF10B981);
      case AccountType.credit:
        return const Color(0xFFEF4444);
      case AccountType.investment:
        return const Color(0xFFF59E0B);
    }
  }
}

class Account {
  final String id;
  final String name;
  final AccountType type;
  final double balance;
  final String accountNumber;
  final String? description;
  final DateTime createdAt;
  final bool isActive;

  const Account({
    required this.id,
    required this.name,
    required this.type,
    required this.balance,
    required this.accountNumber,
    this.description,
    required this.createdAt,
    this.isActive = true,
  });

  String get formattedBalance => '\$${balance.toStringAsFixed(2)}';

  String get maskedAccountNumber {
    if (accountNumber.length <= 4) return accountNumber;
    return '****${accountNumber.substring(accountNumber.length - 4)}';
  }

  bool get isPositiveBalance => balance >= 0;

  String get statusText => isActive ? 'Active' : 'Inactive';

  @override
  String toString() {
    return 'Account(id: $id, name: $name, type: $type, balance: $balance)';
  }

  Account copyWith({
    String? id,
    String? name,
    AccountType? type,
    double? balance,
    String? accountNumber,
    String? description,
    DateTime? createdAt,
    bool? isActive,
  }) {
    return Account(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      balance: balance ?? this.balance,
      accountNumber: accountNumber ?? this.accountNumber,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
    );
  }
}
