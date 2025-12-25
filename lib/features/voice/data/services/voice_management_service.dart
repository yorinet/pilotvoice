import 'package:pilotvoice/features/voice/domain/services/voice_processor.dart';
import 'package:pilotvoice/features/inventory/data/repositories/product_repository.dart';

enum VoiceState { idle, listening, thinking, displaying }

class VoiceManagementService {
  final VoiceProcessor _stt;
  final LlmService _llm;
  final ProductRepository _repository;

  VoiceManagementService(this._stt, this._llm, this._repository);

  Future<void> init() async {
    await _stt.init();
    await _llm.init();
  }

  Future<Map<String, dynamic>> startListening() async {
    // 1. STT: Voix -> Texte
    final rawText = await _stt.processSpeech();

    // 2. Contexte: Récupérer produits pour aider le LLM
    final products = _repository
        .getAllProducts()
        .map(
          (p) => {
            'id': p.id,
            'designation': p.designation,
            'barcode': p.barcode,
          },
        )
        .toList();

    // 3. LLM: Texte -> JSON Structuré
    final result = await _llm.analyzeText(rawText, context: products);

    return result;
  }
}
