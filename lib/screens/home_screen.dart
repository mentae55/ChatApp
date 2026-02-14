import 'package:chat_app/constants/app_colors.dart';
import 'package:chat_app/services/chat_service.dart';
import 'package:chat_app/widgets/user_card.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/gemini_service.dart';
import '../view_model/view_model.dart';
import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    ChatService.fetchUsers();
    print(vm.users.value.length);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.appBarBackground,
        foregroundColor: Colors.white,
        toolbarHeight: 100,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
        ],
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Whatsapp"),
            const SizedBox(height: 10),
            ValueListenableBuilder(
              valueListenable: vm.users,
              builder: (BuildContext context, value, Widget? child) {
                return Text(
                  "${vm.users.value.length} users available",
                  style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                );
              },
            ),
          ],
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: vm.users,
        builder: (BuildContext context, value, Widget? child) {
          return ListView.separated(
            padding: EdgeInsets.only(top: 30),
            itemCount: vm.users.value.length + 1,
            separatorBuilder: (context, index) {
              return SizedBox(height: 12);
            },

            itemBuilder: (context, index) {
              if (index == 0) {
                return InkWell(
                  onTap: () async {
                    final chatId = await ChatService.createChatBotRoom();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatScreen(chatId: chatId),
                      ),
                    );
                  },
                  child: UserCard(),
                );
              }
              final user = vm.users.value[index - 1];
              return InkWell(
                onTap: () async {
                  final chatId = ChatService.generateChatRoomId(user.id);
                  final isExisting = await ChatService.checkIfChatExists(
                    chatId,
                  );
                  if (!isExisting) {
                    print("Creating chat room ");
                    ChatService.createChatRoom(chatId);
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ChatScreen(chatId: chatId, model: user),
                    ),
                  );
                },
                child: UserCard(user: vm.users.value[index - 1]),
              );
            },
          );
        },
      ),
    );
  }
}
