import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../models/transaction.dart';
import '../models/account.dart';
import '../utils/colors.dart';
import '../utils/navigation_utils.dart';
import '../widgets/bird_character.dart';
import 'send_money_screen.dart';
import 'request_money_screen.dart';
import 'transaction_history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _heroAnimationController;
  late Animation<double> _heroBounceAnimation;
  late AnimationController _balanceAnimationController;
  late Animation<double> _balanceSlideAnimation;
  late AnimationController _actionsAnimationController;
  late Animation<double> _actionsSlideAnimation;
  late AnimationController _transactionsAnimationController;
  late Animation<double> _transactionsOpacityAnimation;

  @override
  void initState() {
    super.initState();

    // Hero character animation
    _heroAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _heroBounceAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -20).chain(
          CurveTween(curve: Curves.easeOut),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -20, end: 0).chain(
          CurveTween(curve: Curves.bounceOut),
        ),
        weight: 50,
      ),
    ]).animate(_heroAnimationController);

    // Balance animation
    _balanceAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _balanceSlideAnimation = Tween<double>(
      begin: 50,
      end: 0,
    ).animate(CurvedAnimation(
      parent: _balanceAnimationController,
      curve: Curves.easeOut,
    ));

    // Actions animation
    _actionsAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _actionsSlideAnimation = Tween<double>(
      begin: 30,
      end: 0,
    ).animate(CurvedAnimation(
      parent: _actionsAnimationController,
      curve: Curves.easeOut,
    ));

    // Transactions animation
    _transactionsAnimationController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );

    _transactionsOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _transactionsAnimationController,
      curve: Curves.easeInOut,
    ));

    // Start animations with staggered delays
    _heroAnimationController.repeat();
    _balanceAnimationController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      _actionsAnimationController.forward();
    });
    Future.delayed(const Duration(milliseconds: 400), () {
      _transactionsAnimationController.forward();
    });
  }

  @override
  void dispose() {
    _heroAnimationController.dispose();
    _balanceAnimationController.dispose();
    _actionsAnimationController.dispose();
    _transactionsAnimationController.dispose();
    super.dispose();
  }

  Color _getTransactionTypeColor(TransactionType type) {
    switch (type) {
      case TransactionType.credit:
        return Colors.green;
      case TransactionType.debit:
        return Colors.red;
      case TransactionType.transfer:
        return Colors.blue;
      case TransactionType.payment:
        return Colors.orange;
      case TransactionType.deposit:
        return Colors.green;
      case TransactionType.withdrawal:
        return Colors.red;
    }
  }

  IconData _getTransactionTypeIcon(TransactionType type) {
    switch (type) {
      case TransactionType.credit:
        return Icons.arrow_downward;
      case TransactionType.debit:
        return Icons.arrow_upward;
      case TransactionType.transfer:
        return Icons.swap_horiz;
      case TransactionType.payment:
        return Icons.payment;
      case TransactionType.deposit:
        return Icons.account_balance;
      case TransactionType.withdrawal:
        return Icons.atm;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        if (appState.isLoading) {
          return const _LoadingView();
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('MoneyHero Bank'),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {
                  // Show notifications with enhanced 3D effect
                  Navigator.of(context).push(
                    NavigationUtils.create3DFlipRoute(
                      Dialog(
                        backgroundColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.8,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: AppColors.cardGradient,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.2),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Notifications',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.close),
                                    onPressed: () => Navigator.of(context).pop(),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              const Divider(),
                              const SizedBox(height: 10),
                              // Notification items with staggered animations
                              _buildNotificationItem(
                                Icons.account_balance,
                                'Payment Received',
                                'You received \$250.00 from John Smith',
                                '2 hours ago',
                                AppColors.success,
                              ),
                              const SizedBox(height: 15),
                              _buildNotificationItem(
                                Icons.credit_card,
                                'Card Transaction',
                                'Your card was used for \$45.60 at Amazon',
                                '5 hours ago',
                                AppColors.primary,
                              ),
                              const SizedBox(height: 15),
                              _buildNotificationItem(
                                Icons.security,
                                'Security Alert',
                                'New device logged in to your account',
                                '1 day ago',
                                AppColors.warning,
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text('Close'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.person_outline),
                onPressed: () {
                  // Show profile options with enhanced slow motion effect
                  Navigator.of(context).push(
                    NavigationUtils.createSlowMotionRoute(
                      Dialog(
                        backgroundColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.8,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: AppColors.cardGradient,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.secondary.withValues(alpha: 0.2),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Account Settings',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 20),
                              _buildSettingsItem(
                                Icons.person,
                                'Profile',
                                'Manage your personal information',
                                AppColors.primary,
                                () {
                                  Navigator.pop(context);
                                  _showFeatureComingSoon('Profile settings');
                                },
                              ),
                              const SizedBox(height: 10),
                              _buildSettingsItem(
                                Icons.security,
                                'Security',
                                'Update passwords and security settings',
                                AppColors.secondary,
                                () {
                                  Navigator.pop(context);
                                  _showFeatureComingSoon('Security settings');
                                },
                              ),
                              const SizedBox(height: 10),
                              _buildSettingsItem(
                                Icons.notifications,
                                'Notifications',
                                'Manage notification preferences',
                                AppColors.accentWarm,
                                () {
                                  Navigator.pop(context);
                                  _showFeatureComingSoon('Notification settings');
                                },
                              ),
                              const SizedBox(height: 10),
                              _buildSettingsItem(
                                Icons.payment,
                                'Payment Methods',
                                'Manage your payment options',
                                AppColors.accentCool,
                                () {
                                  Navigator.pop(context);
                                  _showFeatureComingSoon('Payment methods');
                                },
                              ),
                              const SizedBox(height: 10),
                              _buildSettingsItem(
                                Icons.help,
                                'Help & Support',
                                'Get help with your account',
                                AppColors.info,
                                () {
                                  Navigator.pop(context);
                                  _showFeatureComingSoon('Help and support');
                                },
                              ),
                              const SizedBox(height: 10),
                              _buildSettingsItem(
                                Icons.logout,
                                'Logout',
                                'Sign out of your account',
                                AppColors.error,
                                () {
                                  Navigator.pop(context);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text('Logged out successfully'),
                                      backgroundColor: AppColors.success,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    foregroundColor: AppColors.textSecondary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text('Close'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome section with hero character
                _buildWelcomeSection(),

                const SizedBox(height: 24),

                // Total balance card
                _buildBalanceCard(appState),

                const SizedBox(height: 24),

                // Quick actions
                _buildQuickActions(),

                const SizedBox(height: 24),

                // Recent transactions
                _buildRecentTransactions(appState),

                const SizedBox(height: 24),

                // Account overview
                _buildAccountOverview(appState),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWelcomeSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back!',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'John Doe',
                  style: TextStyle(
                    fontSize: 24,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'How can I help you today?',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          AnimatedBuilder(
            animation: _heroBounceAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _heroBounceAnimation.value),
                child: const BirdCharacter(
                  size: 80,
                  isHappy: true,
                  isFlapping: true,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard(AppState appState) {
    return AnimatedBuilder(
      animation: _balanceSlideAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_balanceSlideAnimation.value, 0),
          child: Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateX(_balanceSlideAnimation.value * 0.0005),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Balance',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          appState.isBalanceVisible 
                              ? Icons.visibility 
                              : Icons.visibility_off,
                          color: Colors.white.withValues(alpha: 0.7),
                          size: 20,
                        ),
                        onPressed: () {
                          // Toggle balance visibility with animation
                          appState.toggleBalanceVisibility();
                          _heroAnimationController.reset();
                          _heroAnimationController.forward();
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    appState.isBalanceVisible 
                        ? '\$${appState.totalBalance.toStringAsFixed(2)}'
                        : '••••••',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '+2.5% from last month',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuickActions() {
    return FadeTransition(
      opacity: _transactionsOpacityAnimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildQuickActionButton(
                icon: Icons.send,
                label: 'Send',
                color: AppColors.secondary,
                onTap: () {
                  Navigator.of(context).push(
                    NavigationUtils.createSlideRotateRoute(const SendMoneyScreen()),
                  );
                },
              ),
              const SizedBox(width: 16),
              _buildQuickActionButton(
                icon: Icons.call_received,
                label: 'Request',
                color: AppColors.primary,
                onTap: () {
                  Navigator.of(context).push(
                    NavigationUtils.create3DFlipRoute(const RequestMoneyScreen()),
                  );
                },
              ),
              const SizedBox(width: 16),
              _buildQuickActionButton(
                icon: Icons.add,
                label: 'Top Up',
                color: AppColors.accentWarm,
                onTap: () {
                  // Show top up options with scale fade effect
                  Navigator.of(context).push(
                    NavigationUtils.createScaleFadeRoute(
                      Dialog(
                        backgroundColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.8,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: AppColors.cardGradient,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.accentWarm.withValues(alpha: 0.2),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Top Up Account',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 20),
                              _buildSettingsItem(
                                Icons.account_balance,
                                'Bank Transfer',
                                'Transfer money from your bank account',
                                AppColors.primary,
                                () {
                                  Navigator.pop(context);
                                  _showFeatureComingSoon('Bank transfer');
                                },
                              ),
                              const SizedBox(height: 10),
                              _buildSettingsItem(
                                Icons.credit_card,
                                'Card Payment',
                                'Pay with your debit or credit card',
                                AppColors.secondary,
                                () {
                                  Navigator.pop(context);
                                  _showFeatureComingSoon('Card payment');
                                },
                              ),
                              const SizedBox(height: 10),
                              _buildSettingsItem(
                                Icons.phone_android,
                                'Mobile Payment',
                                'Pay using your mobile wallet',
                                AppColors.accentCool,
                                () {
                                  Navigator.pop(context);
                                  _showFeatureComingSoon('Mobile payment');
                                },
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    foregroundColor: AppColors.textSecondary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text('Close'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedBuilder(
          animation: _actionsSlideAnimation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _actionsSlideAnimation.value),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withValues(alpha: 0.1),
                      color.withValues(alpha: 0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: color.withValues(alpha: 0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            color.withValues(alpha: 0.2),
                            color.withValues(alpha: 0.1),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: color, size: 24),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      label,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildRecentTransactions(AppState appState) {
    return FadeTransition(
      opacity: _transactionsOpacityAnimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Transactions',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    NavigationUtils.createSlideRoute(const TransactionHistoryScreen()),
                  );
                },
                child: Text(
                  'View All',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                ...appState.recentTransactions.take(3).map((transaction) {
                  return _buildTransactionItem(transaction);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(transaction) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFE5E7EB), width: 0.5),
        ),
      ),
      child: Row(
        children: [
          // 3D effect on icon
          Transform(
            transform: Matrix4.identity()..setEntry(3, 2, 0.001),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _getTransactionTypeColor(transaction.type)
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getTransactionTypeIcon(transaction.type),
                color: _getTransactionTypeColor(transaction.type),
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.description,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  transaction.formattedDate,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            transaction.formattedAmount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color:
                  transaction.isPositive ? AppColors.success : AppColors.error,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountOverview(AppState appState) {
    return FadeTransition(
      opacity: _transactionsOpacityAnimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Accounts',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                ...appState.accounts.take(2).map((account) {
                  return _buildAccountItem(account);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountItem(account) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFE5E7EB), width: 0.5),
        ),
      ),
      child: Row(
        children: [
          // 3D effect on icon
          Transform(
            transform: Matrix4.identity()..setEntry(3, 2, 0.001),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _getAccountTypeColor(account.type).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getAccountTypeIcon(account.type),
                color: _getAccountTypeColor(account.type),
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  account.name,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  account.maskedAccountNumber,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Consumer<AppState>(
            builder: (context, appState, child) {
              return Text(
                appState.isBalanceVisible 
                    ? account.formattedBalance
                    : '••••••',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: account.isPositiveBalance
                      ? AppColors.textPrimary
                      : AppColors.error,
                  fontSize: 16,
                ),
              );
            }
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(IconData icon, String title, String message, String time, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem(IconData icon, String title, String description, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.05)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: AppColors.textLight, size: 16),
          ],
        ),
      ),
    );
  }

  void _showFeatureComingSoon(String featureName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$featureName feature coming soon'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Color _getAccountTypeColor(dynamic type) {
    switch (type) {
      case AccountType.checking:
        return const Color(0xFF6366F1);
      case AccountType.savings:
        return const Color(0xFF10B981);
      case AccountType.credit:
        return const Color(0xFFEF4444);
      case AccountType.investment:
        return const Color(0xFFF59E0B);
      default:
        return Colors.grey;
    }
  }

  IconData _getAccountTypeIcon(dynamic type) {
    switch (type) {
      case AccountType.checking:
        return Icons.account_balance_wallet;
      case AccountType.savings:
        return Icons.savings;
      case AccountType.credit:
        return Icons.credit_card;
      case AccountType.investment:
        return Icons.trending_up;
      default:
        return Icons.help;
    }
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MoneyHero Bank'),
      ),
      body: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}