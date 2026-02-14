
import 'package:chat_app/models/chat_message_model.dart';
import 'package:chat_app/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../view_model/view_model.dart';

class ChatService {
  static Future<void> fetchUsers() async {
    final userSnapshot = await FirebaseFirestore.instance
        .collection('users')
        .get();
    final allDOcs = userSnapshot.docs;
    final filteredDocs = allDOcs.where((doc) {
      return doc['id'] != FirebaseAuth.instance.currentUser!.uid;
    });
    final users = filteredDocs.map((doc) {
      return UserModel.fromMap(doc.data());
    }).toList();
    vm.users.value = users;
  }

  static String generateChatRoomId(String receiverId) {
    String id = '';
    final currentUserId = FirebaseAuth.instance.currentUser!.uid;
    if (receiverId.compareTo(currentUserId) > 0) {
      id = '$receiverId$currentUserId';
    } else {
      id = '$currentUserId$receiverId';
    }
    return id;
  }

  static Future<bool> checkIfChatExists(String chatId) async {
    final chatRoomDoc = await FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .get();
    return chatRoomDoc.exists;
  }

  static Future<void> createChatRoom(String chatId) async {
    await FirebaseFirestore.instance.collection('chats').doc(chatId).set({});
  }

  static Future<void> sendMessage(
    String chatId,
    ChatMessageModel chatMassageModel,
  ) async {
    await FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(chatMassageModel.messageId)
        .set(chatMassageModel.toMap());
  }

  static Stream<List<ChatMessageModel>> getMessages(String chatId) {
    final messagesSnapshot = FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('time')
        .snapshots();
    final messages = messagesSnapshot.map((snapshot) {
      return snapshot.docs
          .map((doc) => ChatMessageModel.fromMap(doc.data()))
          .toList();
    });
    return messages;
  }

  static Future<void> deleteMessage({required String chatId, required String messageId}) async {
    await FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(messageId)
        .delete();
  }
  static Future<String> createChatBotRoom() async {
    final chatId = '${FirebaseAuth.instance.currentUser!.uid}_gemini_';
   final chatRoomDoc = await FirebaseFirestore.instance.collection('chats').doc(chatId).get();
    if (!chatRoomDoc.exists) {
      await FirebaseFirestore.instance.collection('chats').doc(chatId).set({});
    }
return chatId;
  }
}
