import 'dart:math';


class PitchData {
  final double pitch;          // Hz cinsinden frekans
  final double probability;    // Güven skoru (0.0 - 1.0)
  final bool isPitched;        // Ses tespit edildi mi
  final int timestamp;         // Zaman damgası (milliseconds)

  PitchData({
    required this.pitch,
    required this.probability,
    required this.isPitched,
    required this.timestamp,
  });

  factory PitchData.fromMap(Map<dynamic, dynamic> map) {
    return PitchData(
      pitch: (map['pitch'] as num).toDouble(),
      probability: (map['probability'] as num).toDouble(),
      isPitched: map['isPitched'] as bool,
      timestamp: map['timestamp'] as int,
    );
  }

  /// Frekansı nota ismine çevirir (örn: 440Hz -> A4)
  String get noteName {
    if (pitch <= 0 || pitch.isNaN || pitch.isInfinite) return 'N/A';
    
    const noteNames = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'];
    
    // A4 = 440 Hz referans
    // MIDI note number = 69 + 12 * log2(freq/440)
    final noteNumber = 69 + 12 * (log(pitch / 440.0) / ln2);
    final roundedNoteNumber = noteNumber.round();
    final octave = ((roundedNoteNumber ~/ 12) - 1);
    final noteIndex = roundedNoteNumber % 12;
    final note = noteNames[noteIndex];
    
    return '$note$octave';
  }

  /// Frekansın notaya ne kadar yakın olduğunu cent cinsinden hesaplar
  double get centsOffPitch {
    if (pitch <= 0 || pitch.isNaN || pitch.isInfinite) return 0;
    
    // MIDI note number
    final noteNumber = 69 + 12 * (log(pitch / 440.0) / ln2);
    final nearestNote = noteNumber.round();
    return 100 * (noteNumber - nearestNote);
  }

  @override
  String toString() {
    return 'PitchData(pitch: ${pitch.toStringAsFixed(2)} Hz, '
           'note: $noteName, '
           'probability: ${(probability * 100).toStringAsFixed(1)}%, '
           'isPitched: $isPitched)';
  }
}