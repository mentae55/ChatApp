import 'package:chat_app/constants/app_colors.dart';
import 'package:chat_app/models/chat_message_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../services/chat_service.dart';

class ChatCard extends StatelessWidget {
  final ChatMessageModel chatMassageModel;
  final String chatId;

  const ChatCard({
    super.key,
    required this.chatMassageModel,
    required this.chatId,
  });

  @override
  Widget build(BuildContext context) {
    final isSent =
        chatMassageModel.senderId == FirebaseAuth.instance.currentUser!.uid;
    return InkWell(
      onLongPress: () {
        if(isSent) {
          deleteDialog(
            context,
            chatId: chatId,
            messageId: chatMassageModel.messageId,
          );
        }
      },

      child: Align(
        alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
            padding: EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: isSent ? AppColors.chatBubbleBackground : Colors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20),
                bottomRight: isSent ? Radius.circular(0) : Radius.circular(20),
                topLeft: Radius.circular(20),
                bottomLeft: isSent ? Radius.circular(20) : Radius.circular(0),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                !isSent
                    ? Text(
                        chatMassageModel.senderName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: AppColors.appBarBackground,
                        ),
                      )
                    : SizedBox(height: 0),

                Text(chatMassageModel.message, style: TextStyle(fontSize: 14)),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 30,
                  children: [
                    Text(
                      timeago.format(chatMassageModel.time),
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    isSent
                        ? Icon(Icons.done_all, color: Colors.blue, size: 18)
                        : SizedBox(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<dynamic> deleteDialog(
  BuildContext context, {
  required String chatId,
  required String messageId,
}) async {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

        title: Text(
          'Delete',
          style: TextStyle(color: AppColors.appBarBackground),
        ),
        content: Text(
          'Are you sure you want to delete this message?',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Cancel', style: TextStyle(color: Colors.black54)),
          ),
          TextButton(
            onPressed: () async {
              await ChatService.deleteMessage(
                chatId: chatId,
                messageId: messageId,
              );
              Navigator.pop(context);
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      );
    },
    barrierDismissible: true,
  );
}
