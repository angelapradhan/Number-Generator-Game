import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_widgets/widgets/number_button.dart';

class NumberGeneraterGamePages extends StatefulWidget {
  const NumberGeneraterGamePages({super.key});

  @override
  State<NumberGeneraterGamePages> createState() =>
      _NumberGeneraterGamePagesState();
}

class _NumberGeneraterGamePagesState extends State<NumberGeneraterGamePages> {
  final Random _random = Random();

  static const int maxRounds = 10;

  int leftNumber = 1;
  int rightNumber = 2;
  int roundsPlayed = 0;
  int correctCount = 0;
  int incorrectCount = 0;
  String lastFeedback = 'Tap the higher number (1 – 100)';
  bool? lastWasCorrect;
  String finalResult = '';

  @override
  void initState() {
    super.initState();
    _generateDistinctPair();
  }

  // 1 to 100 bich ko duita distinct (equal nahune) number generate garcha
  void _generateDistinctPair() {
    final int first = _random.nextInt(100) + 1;
    int second = _random.nextInt(100) + 1;

    while (second == first) {
      second = _random.nextInt(100) + 1;
    }

    leftNumber = first;
    rightNumber = second;
  }

  void _onNumberClicked(int clickedValue) {
    if (roundsPlayed >= maxRounds) return;

    final int otherValue = clickedValue == leftNumber
        ? rightNumber
        : leftNumber;
    final bool isHighest = clickedValue > otherValue;

    setState(() {
      roundsPlayed++;
      lastWasCorrect = isHighest;

      if (isHighest) {
        correctCount++;
        lastFeedback = 'Correct! $clickedValue > $otherValue';
      } else {
        incorrectCount++;
        lastFeedback = 'Incorrect! $clickedValue < $otherValue';
      }

      if (roundsPlayed >= maxRounds) {
        finalResult = correctCount > incorrectCount ? 'You Won!' : 'You Lose!';
      } else {
        _generateDistinctPair();
      }
    });
  }

  void _restartGame() {
    setState(() {
      roundsPlayed = 0;
      correctCount = 0;
      incorrectCount = 0;
      lastFeedback = 'Tap the higher number (1 – 100)';
      lastWasCorrect = null;
      finalResult = '';
      _generateDistinctPair();
    });
  }

  Widget _statBox({
    required String title,
    required int value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.black12),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$value',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isGameOver = roundsPlayed >= maxRounds;
    final int currentRoundDisplay = isGameOver ? maxRounds : roundsPlayed + 1;

    Color feedbackBg = Colors.white.withValues(alpha: 0.85);
    Color feedbackColor = Colors.black87;
    if (lastWasCorrect == true) {
      feedbackBg = Colors.green;
      feedbackColor = Colors.green;
    } else if (lastWasCorrect == false) {
      feedbackBg = Colors.red;
      feedbackColor = const Color.fromARGB(255, 252, 228, 227);
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 253, 199, 217),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Header & Progress
              Column(
                children: [
                  const Text(
                    'Number Generator',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.black26),
                    ),
                    child: Text(
                      'Round $currentRoundDisplay / $maxRounds',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: roundsPlayed / maxRounds,
                      minHeight: 7,
                      backgroundColor: Colors.white.withValues(alpha: 0.5),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),

              // Number Buttons & Feedback
              Column(
                children: [
                  Row(
                    children: [
                      NumberButton(
                        number: leftNumber,
                        isDisabled: isGameOver,
                        onPressed: () => _onNumberClicked(leftNumber),
                      ),
                      const SizedBox(width: 14),
                      NumberButton(
                        number: rightNumber,
                        isDisabled: isGameOver,
                        onPressed: () => _onNumberClicked(rightNumber),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: feedbackBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Text(
                      lastFeedback,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: feedbackColor,
                      ),
                    ),
                  ),
                ],
              ),

              // Result & Full-Width Play Again
              Column(
                children: [
                  Row(
                    children: [
                      _statBox(
                        title: 'CORRECT',
                        value: correctCount,
                        color: Colors.green[800]!,
                      ),
                      const SizedBox(width: 12),
                      _statBox(
                        title: 'INCORRECT',
                        value: incorrectCount,
                        color: Colors.red[800]!,
                      ),
                    ],
                  ),
                  if (finalResult.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: finalResult == 'You Won!'
                              ? Colors.green
                              : Colors.red,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            finalResult,
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              color: finalResult == 'You Won!'
                                  ? Colors.green[800]
                                  : Colors.red[800],
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _restartGame,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  223,
                                  200,
                                  207,
                                ),
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  side: const BorderSide(
                                    color: Colors.black,
                                    width: 2,
                                  ),
                                ),
                              ),
                              child: const Text(
                                'Play Again',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
