import 'dart:async';
import 'package:vosk_flutter/vosk_flutter.dart';
import 'package:pilotvoice/features/voice/domain/services/voice_processor.dart';

class VoskService implements VoiceProcessor {
  // ignore: unused_field
  final VoskFlutterPlugin _vosk = VoskFlutterPlugin.instance();
  // ignore: unused_field
  Model? _model;
  // ignore: unused_field
  Recognizer? _recognizer;

  final _partialController = StreamController<String>.broadcast();

  @override
  Stream<String> get partialResults => _partialController.stream;

  @override
  Future<void> init() async {
    // Model loading logic will go here.
    // Usually involves downloading/copying from assets to local storage.
  }

  @override
  Future<String> processSpeech() async {
    // Implement recording and recognition logic
    return "";
  }

  @override
  Future<void> stopProcessing() async {
    // Stop recording
  }
}
