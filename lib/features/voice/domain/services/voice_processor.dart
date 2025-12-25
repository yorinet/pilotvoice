abstract class VoiceProcessor {
  Future<void> init();
  Future<String> processSpeech();
  Future<void> stopProcessing();
  Stream<String> get partialResults;
}

abstract class LlmService {
  Future<void> init();
  Future<Map<String, dynamic>> analyzeText(
    String text, {
    List<Map<String, dynamic>>? context,
  });
}
