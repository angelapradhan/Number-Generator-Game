import 'package:flutter/material.dart';

class NumberButton extends StatelessWidget {
  final int number;
  final bool isDisabled;
  final VoidCallback onPressed;

  const NumberButton({
    super.key,
    required this.number,
    required this.isDisabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        height: 124,
        child: ElevatedButton(
          onPressed: isDisabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 223, 200, 207),
            disabledBackgroundColor: Colors.white.withValues(alpha: 0.45),
            foregroundColor: Colors.black,
            disabledForegroundColor: Colors.black38,
            elevation: isDisabled ? 0 : 6,
            shadowColor: Colors.black.withValues(alpha: 0.25),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
              side: BorderSide(
                color: isDisabled ? Colors.black26 : Colors.black87,
                width: 2,
              ),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$number',
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'HIGHER?',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}