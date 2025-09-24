import 'package:flutter/foundation.dart';
import '../models/account.dart';
import '../models/transaction.dart';
import '../models/card.dart';
import '../services/mock_data_service.dart';

class AppState extends ChangeNotifier {
  final MockDataService _dataService = MockDataService();

  List<Account> _accounts = [];
  List<Transaction> _transactions = [];
  List<Card> _cards = [];
  Account? _selectedAccount;
  bool _isLoading = false;
  bool _isBalanceVisible = true; // Add balance visibility state

  // Getters
  List<Account> get accounts => _accounts;
  List<Transaction> get transactions => _transactions;
  List<Card> get cards => _cards;
  Account? get selectedAccount => _selectedAccount;
  bool get isLoading => _isLoading;
  bool get isBalanceVisible =>
      _isBalanceVisible; // Add getter for balance visibility

  // Recent transactions (last 5)
  List<Transaction> get recentTransactions => _transactions.take(5).toList();

  // Total balance across all accounts
  double get totalBalance =>
      _accounts.fold(0.0, (sum, account) => sum + account.balance);

  AppState() {
    _initializeData();
  }

  Future<void> _initializeData() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(milliseconds: 500));

      _accounts = _dataService.getAccounts();
      _transactions = _dataService.getTransactions();
      _cards = _dataService.getCards();

      if (_accounts.isNotEmpty) {
        _selectedAccount = _accounts.first;
      }

      debugPrint(
          'Data loaded: ${_transactions.length} transactions, ${_cards.length} cards, ${_accounts.length} accounts');
    } catch (e) {
      debugPrint('Error initializing data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectAccount(Account account) {
    _selectedAccount = account;
    notifyListeners();
  }

  void addTransaction(Transaction transaction) {
    _transactions.insert(0, transaction);
    notifyListeners();
  }

  // Add method to toggle balance visibility
  void toggleBalanceVisibility() {
    _isBalanceVisible = !_isBalanceVisible;
    notifyListeners();
  }

  Future<bool> transferMoney({
    required Account fromAccount,
    required Account toAccount,
    required double amount,
    required String description,
  }) async {
    if (fromAccount.balance < amount) {
      return false;
    }

    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 1500));

      // Update account balances (create new instances since balance is final)
      _accounts = _accounts.map((account) {
        if (account.id == fromAccount.id) {
          return account.copyWith(balance: account.balance - amount);
        } else if (account.id == toAccount.id) {
          return account.copyWith(balance: account.balance + amount);
        }
        return account;
      }).toList();

      // Add transaction records
      final transferOutTransaction = Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: TransactionType.transfer,
        amount: -amount,
        description: 'Transfer to ${toAccount.name}',
        date: DateTime.now(),
        accountId: fromAccount.id,
      );

      final transferInTransaction = Transaction(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        type: TransactionType.transfer,
        amount: amount,
        description: 'Transfer from ${fromAccount.name}',
        date: DateTime.now(),
        accountId: toAccount.id,
      );

      _transactions.insert(0, transferOutTransaction);
      _transactions.insert(0, transferInTransaction);

      return true;
    } catch (e) {
      debugPrint('Error transferring money: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void refreshData() {
    _initializeData();
  }
}
