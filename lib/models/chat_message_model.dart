import 'package:cloud_firestore/cloud_firestore.dart';

class ChatMessageModel {
  final String message;
  final String messageId;
  final String senderId;
  final String senderName;
  final DateTime time;

  ChatMessageModel({
    required this.message,
    required this.time,
    required this.messageId,
    required this.senderId,
    required this.senderName,
  });

  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'id': messageId,
      'time': time ,
      'senderId': senderId,
      'senderName': senderName,
    };
  }

  factory ChatMessageModel.fromMap(Map<String, dynamic> map) {
    return ChatMessageModel(
      senderId: map['senderId'],
      senderName: map['senderName'],
      message: map['message'],
      messageId: map['id'],
      time: (map['time'] as Timestamp).toDate(),
    );
  }
}
