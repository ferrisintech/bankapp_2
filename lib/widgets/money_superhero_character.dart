import 'package:flutter/material.dart';
import 'dart:math';
import '../utils/colors.dart';

class MoneySuperheroCharacter extends StatefulWidget {
  final double size;

  const MoneySuperheroCharacter({
    super.key,
    this.size = 100,
  });

  @override
  State<MoneySuperheroCharacter> createState() =>
      _MoneySuperheroCharacterState();
}

class _MoneySuperheroCharacterState extends State<MoneySuperheroCharacter>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _glowController;
  late AnimationController _pulseController;
  late Animation<double> _floatAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    // Floating animation
    _floatController = AnimationController(
      duration: const Duration(milliseconds: 4000),
      vsync: this,
    );

    _floatAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -15).chain(
          CurveTween(curve: Curves.easeInOutCubic),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -15, end: 0).chain(
          CurveTween(curve: Curves.easeInOutCubic),
        ),
        weight: 50,
      ),
    ]).animate(_floatController);

    // Glow animation
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _glowAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.3, end: 0.8).chain(
          CurveTween(curve: Curves.easeInOutSine),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.8, end: 0.3).chain(
          CurveTween(curve: Curves.easeInOutSine),
        ),
        weight: 50,
      ),
    ]).animate(_glowController);

    // Pulse animation for core
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _pulseAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.3).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.3, end: 1.0).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 50,
      ),
    ]).animate(_pulseController);

    // Start animations
    _floatController.repeat();
    _glowController.repeat();
    _pulseController.repeat();
  }

  @override
  void dispose() {
    _floatController.dispose();
    _glowController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge(
          [_floatController, _glowController, _pulseController]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.heroPrimary.withValues(alpha: _glowAnimation.value),
                  AppColors.heroSecondary.withValues(alpha: 0.8),
                  AppColors.heroAccent.withValues(alpha: 0.6),
                ],
                stops: const [0.2, 0.6, 1.0],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.heroPrimary
                      .withValues(alpha: _glowAnimation.value * 0.5),
                  blurRadius: 30,
                  spreadRadius: 10,
                ),
                BoxShadow(
                  color: AppColors.heroNeon
                      .withValues(alpha: _glowAnimation.value * 0.3),
                  blurRadius: 50,
                  spreadRadius: 20,
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer ring
                Container(
                  width: widget.size * 0.9,
                  height: widget.size * 0.9,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.heroAccent
                          .withValues(alpha: _glowAnimation.value),
                      width: 2,
                    ),
                  ),
                ),

                // Core energy sphere
                AnimatedScale(
                  scale: _pulseAnimation.value,
                  duration: const Duration(milliseconds: 100),
                  child: Container(
                    width: widget.size * 0.5,
                    height: widget.size * 0.5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppColors.heroNeon.withValues(alpha: 0.9),
                          AppColors.heroPrimary.withValues(alpha: 0.7),
                          AppColors.heroGlow.withValues(alpha: 0.5),
                        ],
                        stops: const [0.3, 0.7, 1.0],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.heroNeon.withValues(alpha: 0.6),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        Icons.smart_toy,
                        color: Colors.white,
                        size: widget.size * 0.25,
                      ),
                    ),
                  ),
                ),

                // Circuit patterns
                ..._buildCircuitPatterns(),

                // Data streams
                ..._buildDataStreams(),

                // Energy particles
                ..._buildEnergyParticles(),
              ],
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildCircuitPatterns() {
    return [
      // Top circuit line
      Positioned(
        top: widget.size * 0.15,
        left: widget.size * 0.2,
        right: widget.size * 0.2,
        child: Container(
          height: 2,
          decoration: BoxDecoration(
            color: AppColors.heroAccent.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(1),
          ),
        ),
      ),

      // Bottom circuit line
      Positioned(
        bottom: widget.size * 0.15,
        left: widget.size * 0.2,
        right: widget.size * 0.2,
        child: Container(
          height: 2,
          decoration: BoxDecoration(
            color: AppColors.heroAccent.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(1),
          ),
        ),
      ),

      // Circuit nodes
      Positioned(
        top: widget.size * 0.12,
        left: widget.size * 0.25,
        child: _buildCircuitNode(),
      ),
      Positioned(
        top: widget.size * 0.12,
        right: widget.size * 0.25,
        child: _buildCircuitNode(),
      ),
      Positioned(
        bottom: widget.size * 0.12,
        left: widget.size * 0.25,
        child: _buildCircuitNode(),
      ),
      Positioned(
        bottom: widget.size * 0.12,
        right: widget.size * 0.25,
        child: _buildCircuitNode(),
      ),
    ];
  }

  Widget _buildCircuitNode() {
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        color: AppColors.heroAccent,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.heroAccent.withValues(alpha: 0.8),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildDataStreams() {
    return List.generate(8, (index) {
      final angle = (index * 45) * (3.14159 / 180);
      final radius = widget.size * 0.45;
      final x = cos(angle) * radius;
      final y = sin(angle) * radius;

      return Positioned(
        left: widget.size / 2 + x - 2,
        top: widget.size / 2 + y - 2,
        child: AnimatedOpacity(
          opacity: (index % 2 == 0) ? 0.8 : 0.4,
          duration: const Duration(milliseconds: 800),
          child: Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.heroNeon,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.heroNeon.withValues(alpha: 0.6),
                  blurRadius: 3,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  List<Widget> _buildEnergyParticles() {
    return List.generate(12, (index) {
      final angle = (index * 30) * (3.14159 / 180);
      final radius = widget.size * 0.6;
      final x = cos(angle) * radius;
      final y = sin(angle) * radius;

      return Positioned(
        left: widget.size / 2 + x - 1,
        top: widget.size / 2 + y - 1,
        child: AnimatedOpacity(
          opacity: (index % 3 == 0) ? 0.9 : 0.5,
          duration: const Duration(milliseconds: 1200),
          child: Container(
            width: 2,
            height: 2,
            decoration: BoxDecoration(
              color: AppColors.heroGlow,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.heroGlow.withValues(alpha: 0.8),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
