import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../providers/app_state.dart';
import '../models/account.dart';
import '../utils/colors.dart';
import '../utils/navigation_utils.dart';
import '../widgets/bird_character.dart';

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen>
    with TickerProviderStateMixin {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _recipientController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  Account? _selectedAccount;
  bool _showQRCode = false;
  bool _isProcessing = false;

  late AnimationController _heroAnimationController;
  late Animation<double> _heroBounceAnimation;
  late AnimationController _slideAnimationController;
  late Animation<double> _slideAnimation;
  late AnimationController _formAnimationController;
  late Animation<double> _formScaleAnimation;
  late Animation<double> _formOpacityAnimation;

  @override
  void initState() {
    super.initState();

    // Hero animation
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

    // Slide animation for form
    _slideAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: 50,
      end: 0,
    ).animate(CurvedAnimation(
      parent: _slideAnimationController,
      curve: Curves.easeOut,
    ));

    // Form animations
    _formAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _formScaleAnimation = Tween<double>(
      begin: 0.9,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _formAnimationController,
      curve: Curves.elasticOut,
    ));

    _formOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _formAnimationController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
    ));

    _heroAnimationController.repeat();
    _slideAnimationController.forward();
    _formAnimationController.forward();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _recipientController.dispose();
    _noteController.dispose();
    _heroAnimationController.dispose();
    _slideAnimationController.dispose();
    _formAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Send Money'),
            actions: [
              IconButton(
                icon: Icon(_showQRCode ? Icons.qr_code_scanner : Icons.qr_code),
                onPressed: () {
                  setState(() {
                    _showQRCode = !_showQRCode;
                  });
                  // Add animation when toggling QR code
                  _heroAnimationController.reset();
                  _heroAnimationController.forward();
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Hero character
                AnimatedBuilder(
                  animation: _heroBounceAnimation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _heroBounceAnimation.value),
                      child: const BirdCharacter(
                        size: 120,
                        isHappy: false,
                        isFlapping: true,
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),

                // QR Code or Send Money Form
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 600),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    // Enhanced transition with 3D rotation and scale
                    return Transform(
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(animation.value * 0.2),
                      alignment: Alignment.center,
                      child: ScaleTransition(
                        scale: Tween<double>(
                          begin: 0.9,
                          end: 1.0,
                        ).animate(
                          CurvedAnimation(
                            parent: animation,
                            curve: Curves.elasticOut,
                          ),
                        ),
                        child: FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.1, 0.0),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeInOut,
                              ),
                            ),
                            child: child,
                          ),
                        ),
                      ),
                    );
                  },
                  child: _showQRCode
                      ? _buildQRCodeSection()
                      : _buildSendMoneyForm(appState),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildQRCodeSection() {
    return AnimatedBuilder(
      animation: _slideAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_slideAnimation.value, 0),
          child: ScaleTransition(
            scale: _formScaleAnimation,
            child: FadeTransition(
              opacity: _formOpacityAnimation,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Scan QR Code to Send Money',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.primary.withValues(alpha: 0.1),
                            ),
                          ),
                          child: QrImageView(
                            data: 'https://moneyhero-bank.com/send?user=john_doe',
                            version: QrVersions.auto,
                            size: 200,
                            eyeStyle: QrEyeStyle(
                              eyeShape: QrEyeShape.circle,
                              color: AppColors.primary,
                            ),
                            dataModuleStyle: QrDataModuleStyle(
                              dataModuleShape: QrDataModuleShape.circle,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Share this QR code with others to receive money instantly',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _showQRCode = false;
                        });
                        // Add animation when switching views
                        _heroAnimationController.reset();
                        _heroAnimationController.forward();
                      },
                      icon: const Icon(Icons.send),
                      label: const Text('Send Money Instead'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding:
                            const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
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

  Widget _buildSendMoneyForm(AppState appState) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _slideAnimation,
        _formScaleAnimation,
        _formOpacityAnimation
      ]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_slideAnimation.value, 0),
          child: Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateX(_slideAnimation.value * 0.0005),
            child: ScaleTransition(
              scale: _formScaleAnimation,
              child: FadeTransition(
                opacity: _formOpacityAnimation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // From Account Selection
                    Text(
                      'From Account',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.03),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: DropdownButton<Account>(
                        value: _selectedAccount ?? appState.accounts.first,
                        onChanged: (Account? newValue) {
                          setState(() {
                            _selectedAccount = newValue;
                          });
                          
                          // Add a little animation when account changes
                          _heroAnimationController.reset();
                          _heroAnimationController.forward();
                        },
                        items: appState.accounts
                            .map<DropdownMenuItem<Account>>((Account account) {
                          return DropdownMenuItem<Account>(
                            value: account,
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: account.type.color.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    account.type.icon,
                                    color: account.type.color,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        account.name,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                      Text(
                                        account.formattedBalance,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: AppColors.textSecondary,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        isExpanded: true,
                        underline: Container(),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Amount Input
                    Text(
                      'Amount',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: '0.00',
                        prefixText: '\$',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: AppColors.primary, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      ),
                      style:
                          const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      onChanged: (value) {
                        // Add a little animation when amount changes
                        if (value.isNotEmpty) {
                          _heroAnimationController.reset();
                          _heroAnimationController.forward();
                        }
                      },
                    ),

                    const SizedBox(height: 24),

                    // Recipient Input
                    Text(
                      'Recipient',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _recipientController,
                      decoration: InputDecoration(
                        hintText: 'Email, phone, or account number',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: AppColors.primary, width: 2),
                        ),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.contacts_outlined),
                          onPressed: () {
                            // Show contacts selection with 3D flip effect
                            Navigator.of(context).push(
                              NavigationUtils.create3DFlipRoute(
                                AlertDialog(
                                  title: const Text('Select Contact'),
                                  content: Container(
                                    height: MediaQuery.of(context).size.height * 0.4,
                                    child: ListView(
                                      children: [
                                        ListTile(
                                          leading: CircleAvatar(
                                            backgroundColor:
                                                AppColors.primary.withValues(alpha: 0.1),
                                            child: Icon(Icons.person,
                                                color: AppColors.primary),
                                          ),
                                          title: const Text('John Smith'),
                                          subtitle: const Text('john.smith@email.com'),
                                          onTap: () {
                                            _recipientController.text =
                                                'john.smith@email.com';
                                            Navigator.pop(context);
                                          },
                                        ),
                                        ListTile(
                                          leading: CircleAvatar(
                                            backgroundColor:
                                                AppColors.secondary.withValues(alpha: 0.1),
                                            child: Icon(Icons.person,
                                                color: AppColors.secondary),
                                          ),
                                          title: const Text('Sarah Johnson'),
                                          subtitle: const Text('+1 555-123-4567'),
                                          onTap: () {
                                            _recipientController.text =
                                                '+1 555-123-4567';
                                            Navigator.pop(context);
                                          },
                                        ),
                                        ListTile(
                                          leading: CircleAvatar(
                                            backgroundColor:
                                                AppColors.accentWarm.withValues(alpha: 0.1),
                                            child: Icon(Icons.person,
                                                color: AppColors.accentWarm),
                                          ),
                                          title: const Text('Mike Williams'),
                                          subtitle: const Text('mike.w@example.com'),
                                          onTap: () {
                                            _recipientController.text =
                                                'mike.w@example.com';
                                            Navigator.pop(context);
                                          },
                                        ),
                                        ListTile(
                                          leading: CircleAvatar(
                                            backgroundColor:
                                                AppColors.accentCool.withValues(alpha: 0.1),
                                            child: Icon(Icons.person,
                                                color: AppColors.accentCool),
                                          ),
                                          title: const Text('Emily Davis'),
                                          subtitle: const Text('+1 555-987-6543'),
                                          onTap: () {
                                            _recipientController.text =
                                                '+1 555-987-6543';
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(context).pop(),
                                      child: const Text('Close'),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      ),
                      onChanged: (value) {
                        // Add a little animation when recipient changes
                        if (value.isNotEmpty) {
                          _heroAnimationController.reset();
                          _heroAnimationController.forward();
                        }
                      },
                    ),

                    const SizedBox(height: 24),

                    // Note Input
                    Text(
                      'Note (Optional)',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _noteController,
                      decoration: InputDecoration(
                        hintText: 'Add a note...',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide:
                              BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: AppColors.primary, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      ),
                      maxLines: 3,
                      onChanged: (value) {
                        // Add a little animation when note changes
                        if (value.isNotEmpty) {
                          _heroAnimationController.reset();
                          _heroAnimationController.forward();
                        }
                      },
                    ),

                    const SizedBox(height: 40),

                    // Send Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _isProcessing ? null : _handleSendMoney,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        child: _isProcessing
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.send),
                                  SizedBox(width: 12),
                                  Text(
                                    'Send Money',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleSendMoney() async {
    if (_amountController.text.isEmpty || _recipientController.text.isEmpty) {
      _showSnackBar('Please fill in all required fields');
      return;
    }

    final amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0) {
      _showSnackBar('Please enter a valid amount');
      return;
    }

    final fromAccount = _selectedAccount ??
        Provider.of<AppState>(context, listen: false).accounts.first;
    if (fromAccount.balance < amount) {
      _showSnackBar('Insufficient balance');
      return;
    }

    setState(() {
      _isProcessing = true;
    });

    // Add a success animation to the character
    _heroAnimationController.reset();
    _heroAnimationController.forward();

    // Find recipient account (in a real app, this would be an API call)
    final appState = Provider.of<AppState>(context, listen: false);
    final toAccount = appState.accounts.firstWhere(
      (account) => account.id != fromAccount.id,
      orElse: () => appState.accounts.last,
    );

    // Simulate transfer
    final success = await appState.transferMoney(
      fromAccount: fromAccount,
      toAccount: toAccount,
      amount: amount,
      description: _noteController.text.isNotEmpty
          ? _noteController.text
          : 'Money transfer',
    );

    setState(() {
      _isProcessing = false;
    });

    if (success) {
      // Show success animation with slow motion effect
      Navigator.of(context).push(
        NavigationUtils.createSlowMotionRoute(
          AlertDialog(
            title: const Text('Success!'),
            content: const Text('Money sent successfully!'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        ),
      );
      _clearForm();
      
      // Make character happy after successful transaction
      setState(() {
        // Character will be happy in the build method
      });
    } else {
      _showSnackBar('Failed to send money. Please try again.');
    }
  }

  void _clearForm() {
    _amountController.clear();
    _recipientController.clear();
    _noteController.clear();
  }

  void _showSnackBar(String message, {bool isSuccess = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isSuccess ? AppColors.success : AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}