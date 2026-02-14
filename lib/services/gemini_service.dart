import 'dart:convert';

import 'package:chat_app/models/chat_message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class GeminiService {
  static Future<String> sendMassageToGemini(String message) async {
    final apiKey = dotenv.env['GEMINI_KEY'];
    final endpoint = 'https://openrouter.ai/api/v1/chat/completions';
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $apiKey',
    };
    final Map<String, dynamic> body = {
      "model": "google/gemini-2.5-flash-lite",
      "messages": [
        {
          "role": "user",
          "content": [
            {"type": "text", "text": message},
          ],
        },
      ],
    };
    final Uri url = Uri.parse(endpoint);

    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(body),
    );
    final decodedResponse = jsonDecode(response.body);
    final responseText = decodedResponse['choices'][0]['message']['content'];
    return responseText;
  }

  static Future<void> storeMessageInFirebase(String message,
      String chatId, String messageId) async {
    final model = ChatMessageModel(
      message: message,
      senderId: '_gemini_',
      time: DateTime.now(),
      messageId: UniqueKey().toString(),
      senderName: 'Gemini',
    );
    FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .set(model.toMap());
  }
}
