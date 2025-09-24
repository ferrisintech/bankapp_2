import 'package:flutter/material.dart';
import 'dart:math';
import '../utils/colors.dart';

class AnimeCharacter extends StatefulWidget {
  final double size;
  final bool isHappy;
  final bool isBlinking;
  final bool isWaving;

  const AnimeCharacter({
    super.key,
    this.size = 100,
    this.isHappy = true,
    this.isBlinking = true,
    this.isWaving = false,
  });

  @override
  State<AnimeCharacter> createState() => _AnimeCharacterState();
}

class _AnimeCharacterState extends State<AnimeCharacter>
    with TickerProviderStateMixin {
  late AnimationController _blinkController;
  late AnimationController _bounceController;
  late AnimationController _waveController;
  late Animation<double> _blinkAnimation;
  late Animation<double> _bounceAnimation;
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
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_blinkController, _bounceController, _waveController]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _bounceAnimation.value),
          child: Container(
            width: widget.size,
            height: widget.size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Character head (anime style)
                Container(
                  width: widget.size * 0.8,
                  height: widget.size * 0.8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFFE0BD), // Anime skin tone
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),

                // Face background
                Container(
                  width: widget.size * 0.7,
                  height: widget.size * 0.7,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFFFF5E6), // Lighter skin tone
                  ),
                ),

                // Anime-style eyes with sparkles
                Positioned(
                  top: widget.size * 0.25,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Left eye
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          // Eye outline
                          Container(
                            width: widget.size * 0.2,
                            height: widget.size * 0.2,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.fromBorderSide(
                                BorderSide(color: Colors.black, width: 2),
                              ),
                            ),
                          ),
                          // Eye pupil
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
                                    color: Colors.blue, // Anime blue eyes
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
                              width: widget.size * 0.05,
                              height: widget.size * 0.05,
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
                          // Eye outline
                          Container(
                            width: widget.size * 0.2,
                            height: widget.size * 0.2,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.fromBorderSide(
                                BorderSide(color: Colors.black, width: 2),
                              ),
                            ),
                          ),
                          // Eye pupil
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
                                    color: Colors.blue, // Anime blue eyes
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
                              width: widget.size * 0.05,
                              height: widget.size * 0.05,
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

                // Anime-style mouth (smiling)
                Positioned(
                  bottom: widget.size * 0.25,
                  child: Container(
                    width: widget.size * 0.3,
                    height: widget.size * 0.15,
                    decoration: BoxDecoration(
                      color: widget.isHappy
                          ? const Color(0xFFE53935) // Anime red lips
                          : Colors.grey,
                      borderRadius: BorderRadius.circular(widget.size * 0.1),
                    ),
                  ),
                ),

                // Anime-style cheeks (blush)
                Positioned(
                  top: widget.size * 0.4,
                  left: widget.size * 0.1,
                  child: Container(
                    width: widget.size * 0.15,
                    height: widget.size * 0.1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFFFB6C1).withValues(alpha: 0.4), // Light pink blush
                    ),
                  ),
                ),
                Positioned(
                  top: widget.size * 0.4,
                  right: widget.size * 0.1,
                  child: Container(
                    width: widget.size * 0.15,
                    height: widget.size * 0.1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFFFB6C1).withValues(alpha: 0.4), // Light pink blush
                    ),
                  ),
                ),

                // Anime-style hair (spiky)
                Positioned(
                  top: widget.size * 0.05,
                  child: Container(
                    width: widget.size * 0.7,
                    height: widget.size * 0.4,
                    decoration: BoxDecoration(
                      color: const Color(0xFF8B4513), // Brown hair
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(widget.size * 0.4),
                        topRight: Radius.circular(widget.size * 0.4),
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Hair spikes
                        Positioned(
                          top: 0,
                          left: widget.size * 0.1,
                          child: Container(
                            width: widget.size * 0.08,
                            height: widget.size * 0.15,
                            decoration: BoxDecoration(
                              color: const Color(0xFF8B4513),
                              borderRadius: BorderRadius.vertical(top: Radius.circular(widget.size * 0.05)),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          left: widget.size * 0.25,
                          child: Container(
                            width: widget.size * 0.08,
                            height: widget.size * 0.2,
                            decoration: BoxDecoration(
                              color: const Color(0xFF8B4513),
                              borderRadius: BorderRadius.vertical(top: Radius.circular(widget.size * 0.05)),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          left: widget.size * 0.4,
                          child: Container(
                            width: widget.size * 0.08,
                            height: widget.size * 0.15,
                            decoration: BoxDecoration(
                              color: const Color(0xFF8B4513),
                              borderRadius: BorderRadius.vertical(top: Radius.circular(widget.size * 0.05)),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          left: widget.size * 0.55,
                          child: Container(
                            width: widget.size * 0.08,
                            height: widget.size * 0.18,
                            decoration: BoxDecoration(
                              color: const Color(0xFF8B4513),
                              borderRadius: BorderRadius.vertical(top: Radius.circular(widget.size * 0.05)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Waving hand/arm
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
                            height: widget.size * 0.3,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFE0BD), // Skin tone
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