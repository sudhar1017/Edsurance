import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EddyOverlay {
  static OverlayEntry? _overlayEntry;
  static Timer? _typingTimer;

  static void show(
    BuildContext context, {
    required String message,
    Duration delay = const Duration(seconds: 1),
  }) {
    _overlayEntry?.remove();
    _overlayEntry = null;

    final ValueNotifier<String> displayedText = ValueNotifier('');
    Offset targetOffset = const Offset(205, 2);
    bool showBubble = false;
    final height = MediaQuery.of(context).size.height;


    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: height * 0.12,
          left: 0,
          child: Material(
            color: Colors.transparent,
            child: StatefulBuilder(
              builder: (context, setState) {
                return SizedBox(
                  height: 200,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Eddy Lottie
                      SizedBox(
                        width: 300,
                        height: 450,
                        child: Lottie.asset(
                          'assets/animation/eddy.json',
                          fit: BoxFit.contain,
                        ),
                      ),

                      // 💬 Speech Bubble
                      if (showBubble)
                        TweenAnimationBuilder<Offset>(
                          tween: Tween<Offset>(
                            begin: Offset(40, 20),
                            end: targetOffset,
                          ),
                          duration: const Duration(milliseconds: 1000),
                          curve: Curves.easeOutBack,
                          builder: (context, offset, child) {
                            return Positioned(
                              left: offset.dx,
                              top: offset.dy,
                              child: child!,
                            );
                          },
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 180,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF693095),
                                      Color(0xFF3B0266),
                                      Color(0xFF23003C),
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.3,
                                      ),
                                      blurRadius: 14,
                                      offset: const Offset(6, 6),
                                    ),
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.08,
                                      ),
                                      blurRadius: 8,
                                      offset: const Offset(-4, -4),
                                    ),
                                  ],
                                ),
                                child: ValueListenableBuilder(
                                  valueListenable: displayedText,
                                  builder: (context, value, child) {
                                    return Text(
                                      value,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );

    Overlay.of(context, rootOverlay: true).insert(_overlayEntry!);

    // Delay to show bubble
    Future.delayed(delay, () {
      showBubble = true;
      _overlayEntry?.markNeedsBuild();

      int i = 0;
      _typingTimer = Timer.periodic(const Duration(milliseconds: 40), (timer) {
        if (i < message.length) {
          displayedText.value += message[i];
          i++;
        } else {
          timer.cancel();

          // 🕒 Wait 2 seconds AFTER text is fully typed, then remove Eddy
          Future.delayed(const Duration(seconds: 1), () {
            EddyOverlay.remove();
          });
        }
      });
    });
  }

  static void remove() {
    _typingTimer?.cancel();
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}
