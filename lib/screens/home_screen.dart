import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/progressbar_widget.dart';
import '../widgets/current_exercise_widget.dart';
import '../widgets/play_button_widget.dart';
import '../widgets/microphone_widget.dart';
import '../models/exercise_type.dart';
import '../models/pitch_data.dart';


class HomeScreen extends StatefulWidget {
  final Exercise exercise;

  const HomeScreen({
    super.key,
    required this.exercise,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _requireHold = Duration(seconds: 3);
  static const _maxPitchGap = Duration(milliseconds: 250);

  Timer? _holdTimer;
  Timer? _pitchGapTimer;

  int currentStepIndex = 0;
  bool isCurrentStepMatched = false;

void handlePitchData(PitchData pitchData) {
  
  final currentStep = widget.exercise.steps[currentStepIndex];
  final expectedNote = currentStep.expectedNote;

  final  matches = pitchData.isPitched &&
      expectedNote != null &&
      pitchData.noteName == expectedNote;

  if(!matches){
    _resetHold();
    return;
  }

  _pitchGapTimer?.cancel();
  _pitchGapTimer = Timer(_maxPitchGap, _resetHold);

  _holdTimer ??= Timer(_requireHold, (){
    if (!mounted) return;
    
    _pitchGapTimer?.cancel();
    _pitchGapTimer = null;
    _holdTimer = null;

    setState(() {
      isCurrentStepMatched = true;

    });

  });

} /////// KURCALANSIN!

void _resetHold(){
  _holdTimer?.cancel();
  _holdTimer = null;
 
  _pitchGapTimer?.cancel();
  _pitchGapTimer = null;

}
  
  void nextStep() {
    final hasNextStep = currentStepIndex < widget.exercise.steps.length-1;
    if (!hasNextStep || !isCurrentStepMatched) return;
    
    setState(() {
      currentStepIndex++;
      isCurrentStepMatched = false; // this will reset match status for the new step
    });
    
  }

  void previousStep() {
    if (currentStepIndex > 0) {
      _resetHold();  // Reset match status when going back
      setState(() {
        currentStepIndex--;
        isCurrentStepMatched = false;
      });
    }
  }

  @override
  void dispose() {
    _resetHold();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentStep = widget.exercise.steps[currentStepIndex];
    
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.tertiary,
      appBar: AppBar(
        title: Text(widget.exercise.name),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          children: [
            // Progress bar
            Expanded(
              flex: 1,
              child: ProgressbarWidget(
                currentStep: currentStepIndex + 1,
                totalSteps: widget.exercise.steps.length,
              ),
            ),
            const SizedBox(height: 1),
            
            // Current exercise info
            Expanded(
              flex: 1,
              child: Center(
                child: CurrentExerciseWidget(
                  title: currentStep.title,
                  description: currentStep.description,
                ),
              ),
            ),
            const SizedBox(height: 1),
            
            // Play button ve navigation
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  PlayButtonWidget(
                    audioPath: currentStep.audioPath,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: currentStepIndex > 0 ? previousStep : null,
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward),
                        onPressed: currentStepIndex < widget.exercise.steps.length - 1 && isCurrentStepMatched
                            ? nextStep
                            : null,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Microphone widget 
            Expanded(
              flex: 6,
              child: MicrophoneWidget(
                onPitchData: handlePitchData,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
