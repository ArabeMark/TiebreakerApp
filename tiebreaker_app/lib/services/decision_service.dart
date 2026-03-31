import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/decision_result.dart';
import 'package:flutter/foundation.dart';

class DecisionService extends ChangeNotifier {
  DecisionResult? currentResult;
  bool isLoading = false;
  String? errorMessage;

  final String _apiKEY = "";

  Future<void> analyzeDecision(String decisionPrompt) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final model = GenerativeModel(model: 'gemini-1.5-flash', apiKey: _apiKEY);

      final prompt = '''
      You are a Master Detective solving a mystery. The case to solve is: '$decisionPrompt'.
      Provide a "Case File" divided into these EXACT sections:
      
      SECTION 1
      [The Investigation: Detailed Pros and Cons]
      
      SECTION 2
      [The Evidence: A Markdown Comparison Table of options]
      
      SECTION 3
      [The Deduction: A SWOT Analysis (Strengths, Weaknesses, Opportunities, Threats)]
      
      Use the words 'SECTION 1', 'SECTION 2', and 'SECTION 3' as the only delimiters.
      Maintain a sharp, analytical, and mysterious detective tone.
      ''';

      final response = await model.generateContent([Content.text(prompt)]);
      currentResult = _parseResponse(response.text ?? '', decisionPrompt);
    } catch (e) {
      errorMessage = 'The mystery remains unsolved: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  DecisionResult _parseResponse(String text, String decision) {
    final parts = text.split(RegExp(r'SECTION \d'));
    return DecisionResult(
      decision: decision,
      prosAndCons: parts.length > 1 ? parts[1].trim() : "Investigation failed.",
      comparisonTable: parts.length > 2 ? parts[2].trim() : "No evidence found.",
      swotAnalysis: parts.length > 3 ? parts[3].trim() : "Deduction incomplete.",
    );
  }
}