import 'package:flutter/material.dart';

class ProgressbarWidget extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const ProgressbarWidget({
    Key? key,
    required this.currentStep,
    required this.totalSteps,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (totalSteps > 0)
          LinearProgressIndicator(
            value: currentStep / totalSteps,
          )
        else
          const LinearProgressIndicator(
            value: null, // Indeterminate progress
          ),
      
        const SizedBox(height: 8),
        Text(
          'Adım $currentStep / $totalSteps',
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}
