import 'package:flutter/material.dart';
import 'dart:math';
import '../utils/colors.dart';

class BirdCharacter extends StatefulWidget {
  final double size;
  final bool isHappy;
  final bool isBlinking;
  final bool isFlapping;
  final bool isWaving;

  const BirdCharacter({
    super.key,
    this.size = 100,
    this.isHappy = true,
    this.isBlinking = true,
    this.isFlapping = false,
    this.isWaving = false,
  });

  @override
  State<BirdCharacter> createState() => _BirdCharacterState();
}

class _BirdCharacterState extends State<BirdCharacter>
    with TickerProviderStateMixin {
  late AnimationController _blinkController;
  late AnimationController _bounceController;
  late AnimationController _flapController;
  late AnimationController _waveController;
  late Animation<double> _blinkAnimation;
  late Animation<double> _bounceAnimation;
  late Animation<double> _flapAnimation;
  late Animation<double> _waveAnimation;

  @override
  void initState() {
    super.initState();

    // Blinking animation
    _blinkController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _blinkAnimation = Tween<double>(begin: 1.0, end: 0.1).animate(
      CurvedAnimation(parent: _blinkController, curve: Curves.easeInOut),
    );

    // Bounce animation
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _bounceAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -10).chain(
          CurveTween(curve: Curves.easeOut),
        ),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -10, end: 0).chain(
          CurveTween(curve: Curves.bounceOut),
        ),
        weight: 50,
      ),
    ]).animate(_bounceController);

    // Flap wings animation
    _flapController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _flapAnimation = Tween<double>(
      begin: 0,
      end: pi / 6,
    ).animate(CurvedAnimation(
      parent: _flapController,
      curve: Curves.easeInOut,
    ));

    // Wave animation
    _waveController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _waveAnimation = Tween<double>(
      begin: 0,
      end: pi / 4,
    ).animate(CurvedAnimation(
      parent: _waveController,
      curve: Curves.easeInOut,
    ));

    // Start animations
    if (widget.isBlinking) {
      _startBlinking();
    }
    _bounceController.repeat(reverse: true);
    
    if (widget.isFlapping) {
      _startFlapping();
    }
    
    if (widget.isWaving) {
      _startWaving();
    }
  }

  void _startBlinking() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        _blinkController.forward().then((_) {
          return _blinkController.reverse();
        }).then((_) {
          if (mounted) {
            _startBlinking();
          }
        });
      }
    });
  }

  void _startFlapping() {
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        _flapController.forward().then((_) {
          return _flapController.reverse();
        }).then((_) {
          if (mounted) {
            _startFlapping();
          }
        });
      }
    });
  }

  void _startWaving() {
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        _waveController.forward().then((_) {
          return _waveController.reverse();
        }).then((_) {
          if (mounted) {
            _startWaving();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _blinkController.dispose();
    _bounceController.dispose();
    _flapController.dispose();
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _blinkController, 
        _bounceController, 
        _flapController, 
        _waveController
      ]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _bounceAnimation.value),
          child: Container(
            width: widget.size,
            height: widget.size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Bird body
                Container(
                  width: widget.size * 0.7,
                  height: widget.size * 0.6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF4FC3F7), // Light blue body
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 15,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                ),

                // Bird head
                Positioned(
                  top: widget.size * 0.1,
                  child: Container(
                    width: widget.size * 0.5,
                    height: widget.size * 0.5,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF4FC3F7), // Light blue head
                    ),
                  ),
                ),

                // Bird eyes with sparkles
                Positioned(
                  top: widget.size * 0.2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Left eye
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: widget.size * 0.15,
                            height: widget.size * 0.15,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.fromBorderSide(
                                BorderSide(color: Colors.black, width: 2),
                              ),
                            ),
                          ),
                          AnimatedBuilder(
                            animation: _blinkAnimation,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _blinkAnimation.value,
                                child: Container(
                                  width: widget.size * 0.12,
                                  height: widget.size * 0.12,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.black,
                                  ),
                                ),
                              );
                            },
                          ),
                          // Eye highlight
                          Positioned(
                            top: widget.size * 0.02,
                            left: widget.size * 0.02,
                            child: Container(
                              width: widget.size * 0.04,
                              height: widget.size * 0.04,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: widget.size * 0.15),
                      // Right eye
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: widget.size * 0.15,
                            height: widget.size * 0.15,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.fromBorderSide(
                                BorderSide(color: Colors.black, width: 2),
                              ),
                            ),
                          ),
                          AnimatedBuilder(
                            animation: _blinkAnimation,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _blinkAnimation.value,
                                child: Container(
                                  width: widget.size * 0.12,
                                  height: widget.size * 0.12,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.black,
                                  ),
                                ),
                              );
                            },
                          ),
                          // Eye highlight
                          Positioned(
                            top: widget.size * 0.02,
                            left: widget.size * 0.02,
                            child: Container(
                              width: widget.size * 0.04,
                              height: widget.size * 0.04,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Bird beak
                Positioned(
                  top: widget.size * 0.35,
                  child: Container(
                    width: widget.size * 0.2,
                    height: widget.size * 0.1,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD54F), // Yellow beak
                      borderRadius: BorderRadius.circular(widget.size * 0.05),
                    ),
                  ),
                ),

                // Happy smile
                if (widget.isHappy) ...[
                  Positioned(
                    top: widget.size * 0.45,
                    child: Container(
                      width: widget.size * 0.25,
                      height: widget.size * 0.15,
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: const Color(0xFFE53935), // Red smile
                            width: widget.size * 0.03,
                          ),
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(widget.size * 0.2),
                          topRight: Radius.circular(widget.size * 0.2),
                        ),
                      ),
                    ),
                  ),
                ],

                // Bird wings with flapping animation
                Positioned(
                  left: widget.size * 0.05,
                  top: widget.size * 0.25,
                  child: AnimatedBuilder(
                    animation: _flapAnimation,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: -_flapAnimation.value,
                        child: Container(
                          width: widget.size * 0.3,
                          height: widget.size * 0.2,
                          decoration: BoxDecoration(
                            color: const Color(0xFF4FC3F7), // Light blue wing
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(widget.size * 0.2),
                              bottomLeft: Radius.circular(widget.size * 0.2),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 5,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  right: widget.size * 0.05,
                  top: widget.size * 0.25,
                  child: AnimatedBuilder(
                    animation: _flapAnimation,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _flapAnimation.value,
                        child: Container(
                          width: widget.size * 0.3,
                          height: widget.size * 0.2,
                          decoration: BoxDecoration(
                            color: const Color(0xFF4FC3F7), // Light blue wing
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(widget.size * 0.2),
                              bottomRight: Radius.circular(widget.size * 0.2),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 5,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Bird tail feathers
                Positioned(
                  bottom: widget.size * 0.3,
                  child: Container(
                    width: widget.size * 0.2,
                    height: widget.size * 0.3,
                    decoration: BoxDecoration(
                      color: const Color(0xFF4FC3F7), // Light blue tail
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(widget.size * 0.1)),
                    ),
                  ),
                ),

                // Waving wing
                if (widget.isWaving) ...[
                  Positioned(
                    bottom: widget.size * 0.1,
                    right: widget.size * 0.1,
                    child: AnimatedBuilder(
                      animation: _waveAnimation,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: _waveAnimation.value,
                          child: Container(
                            width: widget.size * 0.15,
                            height: widget.size * 0.25,
                            decoration: BoxDecoration(
                              color: const Color(0xFF4FC3F7), // Light blue wing
                              borderRadius: BorderRadius.circular(widget.size * 0.1),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}