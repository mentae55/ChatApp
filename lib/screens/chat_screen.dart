import 'package:chat_app/constants/app_colors.dart';
import 'package:chat_app/models/user_model.dart';
import 'package:chat_app/services/chat_service.dart';
import 'package:chat_app/services/gemini_service.dart';
import 'package:chat_app/widgets/chat_card.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/chat_message_model.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final UserModel? model;

  const ChatScreen({super.key, required this.chatId, this.model});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late Stream<List<ChatMessageModel>> messages;

  @override
  initState() {
    super.initState();
    messages = ChatService.getMessages(widget.chatId);
    messages.listen((message) {
      print(message.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final TextEditingController messageController = TextEditingController();
    final String messageId = UniqueKey().toString();
    return Scaffold(
      backgroundColor: AppColors.chatBackground,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        backgroundColor: AppColors.appBarBackground,
        actions: [
          SizedBox(
            width: size.width * 0.9,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.grey.shade300,
                child: widget.model != null
                    ? Icon(Icons.person, color: Colors.grey, size: 20)
                    : Image.network(
                        '"https://i.fbcd.co/products/original/green-robot-chatbot-icon-design-illustration-b9a505beef0f6f6e44df18a7357b10b31b4b85cfe3933f7d9369f90897727911.jpg",',
                      ),
              ),
              title: Text(
                widget.model?.name ?? 'Gemini',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                'Online',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 25,
                children: [
                  Icon(Icons.videocam, color: Colors.white, size: 30),
                  Icon(Icons.call, color: Colors.white, size: 30),
                  Icon(Icons.more_vert, color: Colors.white, size: 30),
                ],
              ),
            ),
          ),
        ],
        toolbarHeight: 65,
      ),
      body: Stack(
        children: [
          StreamBuilder(
            stream: messages,
            builder: (context, massage) {
              if (massage.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              } else if (massage.hasError) {
                return Center(child: Text('Error: ${massage.error}'));
              } else if (massage.data!.isEmpty) {
                return SizedBox(
                  width: size.width,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        color: Colors.grey.shade400,
                        size: 100,
                      ),
                      Text(
                        'No Messages Yet',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'start a conversation',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                itemCount: massage.data?.length ?? 0,
                itemBuilder: (context, index) {
                  if (widget.chatId.contains('gemini')) {

                  }
                  return ChatCard(
                    chatMassageModel: massage.data![index],
                    chatId: widget.chatId,
                  );
                },
              );
            },
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: size.height * 0.1,
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 5,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: messageController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.emoji_emotions_outlined,
                          color: Colors.grey,
                        ),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 20,
                          children: [
                            Icon(Icons.attach_file, color: Colors.grey),
                            Icon(Icons.camera_alt, color: Colors.grey),
                            SizedBox(width: 3),
                          ],
                        ),
                        hintText: 'Type a message',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  SizedBox(width: 10),
                  Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: AppColors.appBarBackground,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: IconButton(
                      onPressed: () async {
                        final modelChat = ChatMessageModel(
                          message: messageController.text,
                          senderId: FirebaseAuth.instance.currentUser!.uid,
                          senderName: widget.model?.name ?? 'Gemini',
                          time: DateTime.now(),
                          messageId: messageId,
                        );
                        if (widget.model != null) {
                          await ChatService.sendMessage(
                            widget.chatId,
                            modelChat,
                          );
                        } else {
                          await GeminiService.sendMassageToGemini(
                            messageController.text,
                          );
                        }

                        messageController.clear();
                      },
                      icon: Icon(Icons.send, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
