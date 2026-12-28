class ExerciseType {
  final String title;
  final String description;
  final List<Exercise> exercises;

  ExerciseType({
    required this.title,
    required this.description,
    required this.exercises,
  });
}
// idk is it make sense to have seperately ExerciseType in adition to Exercise class,
// we dont really have much to catogorize yani but maybe we will have in future, idk
// will keep both ofem for now


class Exercise {
  final String name;
  final String description;
  final List<ExerciseStep> steps;

  Exercise({
    required this.name,
    required this.description,
    required this.steps,
  });
}

class ExerciseStep {
  final int stepNumber;
  final String audioPath;
  final String title;
  final String description;
  final String? expectedNote;// Default expected note for all steps

  ExerciseStep({
    required this.stepNumber,
    required this.audioPath,
    required this.title,
    required this.description,
    required this.expectedNote,
  });
}

