import 'dart:async';
import 'package:flutter/services.dart';
import '../models/pitch_data.dart';

/// Pitch detection algoritmaları
enum PitchAlgorithm {
  yin('YIN'),
  mpm('MPM'),
  fftYin('FFT_YIN'),
  dynamicWavelet('DYNAMIC_WAVELET'),
  amdf('AMDF');

  final String value;
  const PitchAlgorithm(this.value);
}

/// Pitch verisi modeli


/// TarsosDSP tabanlı pitch detection servisi
class PitchDetectorService {
  static const MethodChannel _methodChannel = 
      MethodChannel('com.example.luscinia/pitch_detector');
  static const EventChannel _eventChannel = 
      EventChannel('com.example.luscinia/pitch_stream');

  Stream<PitchData>? _pitchStream;
  StreamSubscription<PitchData>? _subscription;

  /// Pitch detection stream'i
  Stream<PitchData> get pitchStream {
    _pitchStream ??= _eventChannel.receiveBroadcastStream().map((data) {
      final pitchData = PitchData.fromMap(data as Map<dynamic, dynamic>);
      print('📊 Flutter received pitch: ${pitchData.pitch.toStringAsFixed(2)} Hz, probability: ${(pitchData.probability * 100).toStringAsFixed(1)}%');
      return pitchData;
    });
    return _pitchStream!;
  }

  /// Pitch detection'ı başlat
  /// 
  /// [algorithm] - Kullanılacak algoritma (varsayılan: YIN)
  /// [sampleRate] - Örnekleme hızı Hz (varsayılan: 22050)
  /// [bufferSize] - Buffer boyutu (varsayılan: 1024)
  Future<void> start({
    PitchAlgorithm algorithm = PitchAlgorithm.yin,
    int sampleRate = 44100,  // Desktop örneğiyle aynı
    int bufferSize = 1024,
  }) async {
    try {
      await _methodChannel.invokeMethod('startPitchDetection', {
        'algorithm': algorithm.value,
        'sampleRate': sampleRate,
        'bufferSize': bufferSize,
      });
    } on PlatformException catch (e) {
      throw PitchDetectionException(
        'Failed to start pitch detection: ${e.message}',
        code: e.code,
      );
    }
  }

  /// Pitch detection'ı durdur
  Future<void> stop() async {
    try {
      await _methodChannel.invokeMethod('stopPitchDetection');
      await _subscription?.cancel();
      _subscription = null;
    } on PlatformException catch (e) {
      throw PitchDetectionException(
        'Failed to stop pitch detection: ${e.message}',
        code: e.code,
      );
    }
  }

  /// Mikrofon izni kontrolü
  Future<bool> checkPermission() async {
    try {
      final result = await _methodChannel.invokeMethod<bool>('checkPermission');
      return result ?? false;
    } on PlatformException catch (e) {
      print('Permission check failed: ${e.message}');
      return false;
    }
  }

  /// Stream'i dinle ve callback ile işle
  void listen(
    void Function(PitchData data) onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    _subscription = pitchStream.listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }

  /// Dinlemeyi iptal et
  void cancelListen() {
    _subscription?.cancel();
    _subscription = null;
  }

  /// Servisi temizle
  void dispose() {
    _subscription?.cancel();
    _subscription = null;
    _pitchStream = null;
  }
}

/// Pitch detection hataları için özel exception
class PitchDetectionException implements Exception {
  final String message;
  final String? code;

  PitchDetectionException(this.message, {this.code});

  @override
  String toString() => 'PitchDetectionException: $message (code: $code)';
}

