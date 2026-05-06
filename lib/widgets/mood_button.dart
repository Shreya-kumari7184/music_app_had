import 'package:flutter/material.dart';

class MoodButton extends StatelessWidget {
  final String mood;
  final String emoji;
  final Color startColor;
  final Color endColor;
  final VoidCallback onTap;

  // ValueNotifier allows us to keep the widget stateless while still managing
  // the minor local state needed for the scale animation.
  final ValueNotifier<bool> _isPressed = ValueNotifier<bool>(false);

  MoodButton({
    super.key,
    required this.mood,
    required this.emoji,
    required this.startColor,
    required this.endColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _isPressed.value = true,
      onTapUp: (_) {
        _isPressed.value = false;
        onTap();
      },
      onTapCancel: () => _isPressed.value = false,
      child: ValueListenableBuilder<bool>(
        valueListenable: _isPressed,
        builder: (context, isPressed, child) {
          return AnimatedScale(
            scale: isPressed ? 0.95 : 1.0,
            duration: const Duration(milliseconds: 100),
            curve: Curves.easeInOut,
            child: child,
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [startColor, endColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: endColor.withAlpha(102), // equivalent to 0.4 opacity
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  emoji,
                  style: const TextStyle(fontSize: 36),
                ),
                const SizedBox(height: 8),
                Text(
                  mood,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
