import 'package:ai_chatbox/core/api_key.dart';
import 'package:ai_chatbox/features/home/models/model.dart';

import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';


class AiChatBox extends ChangeNotifier {
  final _model = GenerativeModel(
    model: 'gemini-3.5-flash-lite',
    apiKey: Secrets.key
  );



  final List<ChatMessageBox> messages = [];
  List<ChatMessageBox> get messageslist => messages;
  bool isLoading = false;
 

 

  Future<void> ask(String question) async {
    messages.add(ChatMessageBox(text: question, isuser: true));
    final aiMessageIndex = messages.length;
    messages.add(const ChatMessageBox(text: '', isuser: false));
    isLoading = true;
    notifyListeners();

    try {
      final stream = _model.generateContentStream([Content.text(question)]);
      var responseText = '';

      await for (final chunk in stream) {
        responseText += chunk.text ?? '';
        messages[aiMessageIndex] =
            ChatMessageBox(text: responseText, isuser: false);
        notifyListeners();
      }
    } catch (e) {
      final errorText = e.toString().contains('503')
          ? 'AI is busy right now. Please try again in a few seconds.'
          : 'Error: $e';
      messages[aiMessageIndex] =
          ChatMessageBox(text: errorText, isuser: false);
      notifyListeners();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}