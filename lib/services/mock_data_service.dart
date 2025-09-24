import '../models/account.dart';
import '../models/transaction.dart';
import '../models/card.dart';
import 'dart:math';

class MockDataService {
  final Random _random = Random();

  // Sample data for generating random transactions
  final List<String> _descriptions = [
    'Grocery Store',
    'Gas Station',
    'Restaurant',
    'Online Shopping',
    'Salary Deposit',
    'ATM Withdrawal',
    'Coffee Shop',
    'Pharmacy',
    'Electricity Bill',
    'Internet Bill',
    'Gym Membership',
    'Movie Tickets',
    'Hotel Booking',
    'Flight Tickets',
    'Taxi Ride',
    'Streaming Service',
    'Book Store',
    'Clothing Store',
    'Electronics Store',
    'Car Payment',
    'Insurance Premium',
    'Medical Bill',
    'Donation',
    'Investment Return',
    'Freelance Payment',
    'Dividend',
    'Refund',
    'Cashback Reward'
  ];

  final List<String> _categories = [
    'Food & Dining',
    'Transportation',
    'Shopping',
    'Income',
    'Utilities',
    'Entertainment',
    'Travel',
    'Healthcare',
    'Investment',
    'Education',
    'Gifts',
    'Other'
  ];

  final List<String> _merchants = [
    'Whole Foods Market',
    'Shell',
    'Starbucks',
    'Amazon',
    'Netflix',
    'Uber',
    'Walmart',
    'Target',
    'McDonald\'s',
    'Apple Store',
    'Best Buy',
    'CVS Pharmacy',
    'Home Depot',
    'Nike',
    'Zara',
    'Spotify',
    'Disney+',
    'Hulu'
  ];

  List<Account> getAccounts() {
    final now = DateTime.now();
    return [
      Account(
        id: 'acc_001',
        name: 'Main Checking',
        type: AccountType.checking,
        balance: 5420.50,
        accountNumber: '****1234',
        description: 'Primary checking account',
        createdAt: now.subtract(const Duration(days: 365)),
        isActive: true,
      ),
      Account(
        id: 'acc_002',
        name: 'High Yield Savings',
        type: AccountType.savings,
        balance: 15750.25,
        accountNumber: '****5678',
        description: 'Emergency fund savings',
        createdAt: now.subtract(const Duration(days: 180)),
        isActive: true,
      ),
      Account(
        id: 'acc_003',
        name: 'Credit Card',
        type: AccountType.credit,
        balance: -1250.75,
        accountNumber: '****9012',
        description: 'Rewards credit card',
        createdAt: now.subtract(const Duration(days: 90)),
        isActive: true,
      ),
      Account(
        id: 'acc_004',
        name: 'Investment Account',
        type: AccountType.investment,
        balance: 8750.00,
        accountNumber: '****3456',
        description: 'Long-term investments',
        createdAt: now.subtract(const Duration(days: 730)),
        isActive: true,
      ),
    ];
  }

  List<Transaction> getTransactions() {
    final now = DateTime.now();
    final List<Transaction> transactions = [];

    // Create exactly 20 transactions with good variety for filtering
    final transactionData = [
      // Credit transactions (positive amounts)
      {
        'type': TransactionType.credit,
        'amount': 2500.00,
        'desc': 'Salary Deposit',
        'cat': 'Income',
        'days': 0,
        'hours': 2
      },
      {
        'type': TransactionType.credit,
        'amount': 120.00,
        'desc': 'Refund',
        'cat': 'Other',
        'days': 1,
        'hours': 0
      },
      {
        'type': TransactionType.credit,
        'amount': 75.00,
        'desc': 'Cashback Reward',
        'cat': 'Rewards',
        'days': 5,
        'hours': 0
      },
      {
        'type': TransactionType.credit,
        'amount': 25.00,
        'desc': 'Interest Earned',
        'cat': 'Income',
        'days': 10,
        'hours': 0
      },
      {
        'type': TransactionType.credit,
        'amount': 150.00,
        'desc': 'Freelance Payment',
        'cat': 'Income',
        'days': 15,
        'hours': 0
      },
      {
        'type': TransactionType.credit,
        'amount': 50.00,
        'desc': 'Birthday Gift',
        'cat': 'Gifts',
        'days': 20,
        'hours': 0
      },
      {
        'type': TransactionType.credit,
        'amount': 200.00,
        'desc': 'Investment Return',
        'cat': 'Investment',
        'days': 25,
        'hours': 0
      },

      // Debit transactions (negative amounts)
      {
        'type': TransactionType.debit,
        'amount': -85.50,
        'desc': 'Grocery Store',
        'cat': 'Food & Dining',
        'days': 0,
        'hours': 6,
        'merchant': 'Whole Foods Market'
      },
      {
        'type': TransactionType.debit,
        'amount': -45.20,
        'desc': 'Gas Station',
        'cat': 'Transportation',
        'days': 1,
        'hours': 0,
        'merchant': 'Shell'
      },
      {
        'type': TransactionType.debit,
        'amount': -25.99,
        'desc': 'Netflix Subscription',
        'cat': 'Entertainment',
        'days': 3,
        'hours': 0,
        'merchant': 'Netflix'
      },
      {
        'type': TransactionType.debit,
        'amount': -12.50,
        'desc': 'Coffee Shop',
        'cat': 'Food & Dining',
        'days': 7,
        'hours': 0,
        'merchant': 'Starbucks'
      },
      {
        'type': TransactionType.debit,
        'amount': -156.78,
        'desc': 'Online Shopping',
        'cat': 'Shopping',
        'days': 8,
        'hours': 0,
        'merchant': 'Amazon'
      },
      {
        'type': TransactionType.debit,
        'amount': -89.99,
        'desc': 'Restaurant',
        'cat': 'Food & Dining',
        'days': 12,
        'hours': 0,
        'merchant': 'Italian Restaurant'
      },
      {
        'type': TransactionType.debit,
        'amount': -67.45,
        'desc': 'Electric Bill',
        'cat': 'Utilities',
        'days': 18,
        'hours': 0
      },
      {
        'type': TransactionType.debit,
        'amount': -125.00,
        'desc': 'Gym Membership',
        'cat': 'Healthcare',
        'days': 22,
        'hours': 0
      },
      {
        'type': TransactionType.debit,
        'amount': -35.75,
        'desc': 'Pharmacy',
        'cat': 'Healthcare',
        'days': 28,
        'hours': 0,
        'merchant': 'CVS Pharmacy'
      },

      // Transfer transactions
      {
        'type': TransactionType.transfer,
        'amount': -500.00,
        'desc': 'Transfer to Savings',
        'cat': 'Transfer',
        'days': 2,
        'hours': 0
      },
      {
        'type': TransactionType.transfer,
        'amount': 200.00,
        'desc': 'Transfer from Checking',
        'cat': 'Transfer',
        'days': 14,
        'hours': 0
      },
      {
        'type': TransactionType.transfer,
        'amount': -300.00,
        'desc': 'Transfer to Investment',
        'cat': 'Transfer',
        'days': 30,
        'hours': 0
      },
      {
        'type': TransactionType.transfer,
        'amount': 100.00,
        'desc': 'Transfer from Credit Card',
        'cat': 'Transfer',
        'days': 35,
        'hours': 0
      },
    ];

    // Create transactions from the data
    for (int i = 0; i < transactionData.length; i++) {
      final data = transactionData[i];
      final date = now.subtract(Duration(
        days: data['days'] as int,
        hours: data['hours'] as int,
      ));

      transactions.add(Transaction(
        id: 'txn_${(i + 1).toString().padLeft(3, '0')}',
        type: data['type'] as TransactionType,
        amount: data['amount'] as double,
        description: data['desc'] as String,
        date: date,
        accountId: _getRandomAccountId(),
        category: data['cat'] as String,
        merchant: data['merchant'] as String?,
      ));
    }

    // Sort transactions by date (newest first)
    transactions.sort((a, b) => b.date.compareTo(a.date));

    return transactions;
  }

  TransactionType _getRandomTransactionType() {
    final types = TransactionType.values;
    return types[_random.nextInt(types.length)];
  }

  String _getRandomAccountId() {
    final accountIds = ['acc_001', 'acc_002', 'acc_003', 'acc_004'];
    return accountIds[_random.nextInt(accountIds.length)];
  }

  List<Card> getCards() {
    final now = DateTime.now();
    return [
      Card(
        id: 'card_001',
        name: 'Primary Debit Card',
        type: CardType.debit,
        cardNumber: '4532015112830366',
        expiryDate: '12/26',
        cvv: '123',
        accountId: 'acc_001',
        status: CardStatus.active,
        creditLimit: 0,
        availableBalance: 5420.50,
        cardholderName: 'John Doe',
        issuedAt: now.subtract(const Duration(days: 365)),
      ),
      Card(
        id: 'card_002',
        name: 'Rewards Credit Card',
        type: CardType.credit,
        cardNumber: '5425233430109903',
        expiryDate: '08/27',
        cvv: '456',
        accountId: 'acc_003',
        status: CardStatus.active,
        creditLimit: 5000.00,
        availableBalance: 3749.25,
        cardholderName: 'John Doe',
        issuedAt: now.subtract(const Duration(days: 90)),
      ),
    ];
  }
}
