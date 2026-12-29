import '../models/exercise_type.dart';

const List<String> vowelExpectedNotes = [
  'A3', 'A#3', 'B3', 'C4', 'C#4', 'D4', 
  'D#4', 'E4', 'F4', 'F#4', 'G4', 'G#4',
  'A4', 'G#4', 'G4', 'F#4', 'F4', 'E4', 
  'D#4', 'D4', 'C#4', 'C4', 'B3', 'A#3',
  'A3'
];

const List<String> vdExpectedNotes = [
  'C4', 'C#4', 'D4', 'D#4', 'E4', 'F4',
  'F#4', 'G4', 'G#4', 'A4', 'A#4', 'B4', 'C5',
  'B4', 'A#4', 'A4', 'G#4', 'G4', 'F#4',
  'F4', 'E4', 'D#4', 'D4', 'C#4', 'C4',
];


final List<ExerciseType> exerciseTypes = [
  ExerciseType(
    title: 'Vowels',
    description: 'This vocal exercise helps you practice singing different vowel sounds.',
    exercises: [
      Exercise(
        name: 'Vowels Exercise',
        description: 'Temel sesli harf egzersizi',
        steps: [

          for (var i=1; i<=vowelExpectedNotes.length; i++)
            ExerciseStep(
              stepNumber: i,
              audioPath: 'assets/audio/vowel/vowel$i.mp3',
              title: '$i. Adım: ${vowelExpectedNotes[i-1]}',
              description: 'notasını i-e-a-o-u sesleriyle çalışın',
              expectedNote: vowelExpectedNotes[i-1],
            ),
        ],
      ),
      // Diğer egzersizler...
    ],
  ),

  ExerciseType(
    title: 'Vocal Dynamics',
    description: 'This exercise helps you practice vocal dynamics by singing different notes with varying intensity.',
    exercises: [
      Exercise(
        name: 'Vocal Dynamics',
        description: 'This exercise helps you practice vocal dynamics by singing different notes with varying intensity.',
        steps: [
          for (var i=1; i<= vdExpectedNotes.length; i++)
            ExerciseStep(
              stepNumber: i,
              audioPath: 'assets/audio/vocal_dynamics/vd$i.mp3',
              title: '$i. Adım: ${vdExpectedNotes[i-1]}',
              description: 'notasını a sesiyle çalışın',
              expectedNote: vdExpectedNotes[i-1],
            ),
        ],
      ),
      // Diğer egzersizler...
    ],
  ),
  // Diğer egzersiz türleri...
];
