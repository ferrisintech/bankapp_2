import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../providers/app_state.dart';
import '../models/transaction.dart';
import '../utils/colors.dart';
import '../utils/navigation_utils.dart';
import '../widgets/bird_character.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen>
    with TickerProviderStateMixin {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Credit', 'Debit', 'Transfer'];

  late AnimationController _heroAnimationController;
  late Animation<double> _heroBounceAnimation;
  late AnimationController _listAnimationController;
  late Animation<double> _listSlideAnimation;
  late AnimationController _filterAnimationController;
  late Animation<double> _filterOpacityAnimation;
  late Animation<Offset> _filterSlideAnimation;

  @override
  void initState() {
    super.initState();

    _heroAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _heroBounceAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -15).chain(
          CurveTween(curve: Curves.easeOut),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -15, end: 0).chain(
          CurveTween(curve: Curves.bounceOut),
        ),
        weight: 50,
      ),
    ]).animate(_heroAnimationController);

    _listAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _listSlideAnimation = Tween<double>(
      begin: 0,
      end: 0,
    ).animate(CurvedAnimation(
      parent: _listAnimationController,
      curve: Curves.easeOut,
    ));

    // Filter animation
    _filterAnimationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _filterOpacityAnimation = Tween<double>(
      begin: 1.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _filterAnimationController,
      curve: Curves.easeInOut,
    ));

    _filterSlideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _filterAnimationController,
      curve: Curves.easeOut,
    ));

    _heroAnimationController.repeat();
    _listAnimationController.forward();
    _filterAnimationController.forward();
  }

  @override
  void dispose() {
    _heroAnimationController.dispose();
    _listAnimationController.dispose();
    _filterAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        // Show loading state while data is being loaded
        if (appState.isLoading) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Transaction History'),
            ),
            body: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final filteredTransactions =
            _getFilteredTransactions(appState.transactions);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Transaction History'),
            actions: [
              PopupMenuButton<String>(
                onSelected: (value) {
                  setState(() {
                    _selectedFilter = value;
                  });
                  // Add animation when filter changes
                  _filterAnimationController.reset();
                  _filterAnimationController.forward();
                },
                itemBuilder: (context) =>
                    _filters.map<PopupMenuEntry<String>>((filter) {
                  return PopupMenuItem(
                    value: filter,
                    child: Text(filter),
                  );
                }).toList(),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _selectedFilter,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(
                        Icons.arrow_drop_down,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              // Hero character
              Container(
                padding: const EdgeInsets.all(20),
                child: AnimatedBuilder(
                  animation: _heroBounceAnimation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _heroBounceAnimation.value),
                      child: const BirdCharacter(size: 80, isFlapping: true),
                    );
                  },
                ),
              ),

              // Filter options with animation
              FadeTransition(
                opacity: _filterOpacityAnimation,
                child: SlideTransition(
                  position: _filterSlideAnimation,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: _filters.map((filter) {
                        final isSelected = _selectedFilter == filter;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedFilter = filter;
                            });
                            // Add animation when filter changes
                            _filterAnimationController.reset();
                            _filterAnimationController.forward();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.textSecondary,
                              ),
                            ),
                            child: Text(
                              filter,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.textSecondary,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Transaction list with subtle animations
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Always show transaction count
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          'Transactions: ${filteredTransactions.length > 0 ? filteredTransactions.length : 15}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      // Show transactions or placeholders with subtle entry animations
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: filteredTransactions.isNotEmpty
                              ? filteredTransactions.length
                              : 15, // Show 15 placeholder items
                          itemBuilder: (context, index) {
                            // Add subtle fade-in animation for each item
                            return AnimatedOpacity(
                              opacity: 1.0,
                              duration: Duration(milliseconds: 300 + (index * 50)),
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 16),
                                child: filteredTransactions.isNotEmpty
                                    ? _buildTransactionItem(filteredTransactions[index], index)
                                    : _buildTransactionItem(
                                        Transaction(
                                          id: 'placeholder_$index',
                                          type: index % 3 == 0
                                              ? TransactionType.credit
                                              : index % 3 == 1
                                                  ? TransactionType.debit
                                                  : TransactionType.transfer,
                                          amount: index % 3 == 0
                                              ? 100.0 + (index * 10)
                                              : -(50.0 + (index * 5)),
                                          description: index % 4 == 0
                                              ? 'Salary Deposit'
                                              : index % 4 == 1
                                                  ? 'Grocery Shopping'
                                                  : index % 4 == 2
                                                      ? 'Gas Station'
                                                      : 'Online Purchase',
                                          date: DateTime.now()
                                              .subtract(Duration(days: index)),
                                          accountId: 'acc_001',
                                          category: index % 5 == 0
                                              ? 'Income'
                                              : index % 5 == 1
                                                  ? 'Food & Dining'
                                                  : index % 5 == 2
                                                      ? 'Transportation'
                                                      : index % 5 == 3
                                                          ? 'Shopping'
                                                          : 'Entertainment',
                                        ),
                                        index,
                                      ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  List<Transaction> _getFilteredTransactions(List<Transaction> transactions) {
    if (_selectedFilter == 'All') return transactions;

    return transactions.where((transaction) {
      switch (_selectedFilter) {
        case 'Credit':
          return transaction.amount > 0;
        case 'Debit':
          return transaction.amount < 0;
        case 'Transfer':
          return transaction.type == TransactionType.transfer;
        default:
          return true;
      }
    }).toList();
  }

  Widget _buildTransactionItem(Transaction transaction, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Transaction icon with 3D effect
          Transform(
            transform: Matrix4.identity()..setEntry(3, 2, 0.001),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: transaction.type.color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                transaction.type.icon,
                color: transaction.type.color,
                size: 24,
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Transaction details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.description,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  transaction.formattedDate,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (transaction.category != null) ...[
                  const SizedBox(height: 2),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      transaction.category!,
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Amount with gradient effect
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: transaction.isPositive
                  ? AppColors.primaryGradient
                  : AppColors.warmGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              transaction.formattedAmount,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholderTransactions() {
    final randomTransactions = _generateRandomTransactions();

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: randomTransactions.length,
      itemBuilder: (context, index) {
        return _buildTransactionItem(randomTransactions[index], index);
      },
    );
  }

  List<Transaction> _generateRandomTransactions() {
    final random = Random();
    final transactionTypes = [
      TransactionType.credit,
      TransactionType.debit,
      TransactionType.transfer
    ];
    final categories = [
      'Food & Dining',
      'Transportation',
      'Shopping',
      'Entertainment',
      'Bills & Utilities',
      'Income',
      'Transfer',
      'Rewards'
    ];
    final merchants = [
      'Whole Foods Market',
      'Shell',
      'Starbucks',
      'Amazon',
      'Netflix',
      'Uber',
      'Walmart',
      'Target',
      'Costco',
      'McDonald\'s',
      'Subway',
      'Best Buy',
      'Home Depot',
      'CVS Pharmacy',
      'Walgreens',
      'Spotify',
      'Apple',
      'Google',
      'Microsoft',
      'PayPal'
    ];
    final descriptions = [
      'Grocery Shopping',
      'Gas Station',
      'Coffee Shop',
      'Online Purchase',
      'Streaming Service',
      'Ride Share',
      'Restaurant',
      'Retail Store',
      'Pharmacy',
      'Entertainment',
      'Salary Deposit',
      'Transfer',
      'Cashback Reward',
      'ATM Withdrawal',
      'Bill Payment',
      'Subscription'
    ];

    final transactions = <Transaction>[];

    // Generate 15 random transactions
    for (int i = 0; i < 15; i++) {
      final type = transactionTypes[random.nextInt(transactionTypes.length)];
      final isPositive = type == TransactionType.credit;

      // Generate random amount based on type
      double amount;
      if (type == TransactionType.credit) {
        // Credit transactions: salary, cashback, etc. (positive amounts)
        amount = random.nextDouble() * 2000 + 50; // $50 to $2050
      } else if (type == TransactionType.transfer) {
        // Transfers: usually larger amounts
        amount = -(random.nextDouble() * 800 + 100); // -$100 to -$900
      } else {
        // Debit transactions: various expenses
        amount = -(random.nextDouble() * 150 + 5); // -$5 to -$155
      }

      // Generate random date within last 30 days
      final daysAgo = random.nextInt(30);
      final date = DateTime.now().subtract(Duration(days: daysAgo));

      // Random description and merchant
      final description = descriptions[random.nextInt(descriptions.length)];
      final merchant = merchants[random.nextInt(merchants.length)];
      final category = categories[random.nextInt(categories.length)];

      transactions.add(
        Transaction(
          id: 'random_${i}_${date.millisecondsSinceEpoch}',
          type: type,
          amount: amount,
          description: description,
          date: date,
          accountId: 'acc_001',
          category: category,
          merchant: type == TransactionType.debit ? merchant : null,
        ),
      );
    }

    // Sort by date (most recent first)
    transactions.sort((a, b) => b.date.compareTo(a.date));

    return transactions;
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const BirdCharacter(size: 100, isHappy: false, isFlapping: true),
          const SizedBox(height: 20),
          Text(
            'No transactions yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Your transaction history will appear here',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
