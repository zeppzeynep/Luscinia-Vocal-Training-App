import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../data/exercise_catalog.dart';
import '../widgets/exercise_card.dart';

class ExerciseListScreen extends StatelessWidget {
  const ExerciseListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.tertiary,
      appBar: AppBar(
        title: const Text('EGZERSİZLER'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: exerciseTypes
            .map((type) => ExerciseCard(
              exerciseType: type,
              onExerciseSelected: (exercise) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                  builder: (_) => HomeScreen(exercise: exercise),
                  )
                );
              }
              ))
            .toList(),
      ),
    );
  }
}
