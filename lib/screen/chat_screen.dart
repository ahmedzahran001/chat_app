import 'package:chat_app_me/model/message_model.dart';
import 'package:chat_app_me/screen/loading_screen.dart';
import 'package:chat_app_me/widget/chat_buble.dart';
import 'package:chat_app_me/widget/constans.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});
  static String id = 'ChatPage';
  final ScrollController _controller = ScrollController();

  CollectionReference messages =
      FirebaseFirestore.instance.collection(kMessagesCollections);
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var userEmail = ModalRoute.of(context)!.settings.arguments as String?;

    return StreamBuilder<QuerySnapshot>(
      stream: messages.orderBy(kSentAt, descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<MessageModel> messagesList = snapshot.data!.docs
              .map((doc) => MessageModel.fromJson(doc))
              .toList();

          return Scaffold(
            appBar: AppBar(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFFFB800),
                    maxRadius: 14,
                    child: Image.asset('asset/images/8.png'),
                  ),
                  const Text(
                    "ocial",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              backgroundColor: const Color(0xFF000000),
              elevation: 0,
              automaticallyImplyLeading: false,
            ),
            body: Stack(
              children: [
                Container(
                  color: const Color(0xFF27241A),
                ),
                Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        reverse: true,
                        controller: _controller,
                        itemCount: messagesList.length,
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        itemBuilder: (context, index) {
                          return messagesList[index].sender == userEmail
                              ? ChatBubleMe(message: messagesList[index])
                              : ChatBubleFriend(message: messagesList[index]);
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(11),
                      child: TextField(
                        style: const TextStyle(color: Colors.white),
                        controller: controller,
                        decoration: InputDecoration(
                          hintText: 'Message',
                          hintStyle: const TextStyle(color: Colors.white),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.send, color: Colors.black),
                            onPressed: () {
                              if (controller.text.trim().isNotEmpty) {
                                messages.add({
                                  kMessages: controller.text.trim(),
                                  kSentAt: DateTime.now(),
                                  'sender': userEmail
                                });
                                controller.clear();
                                _controller.jumpTo(0);
                              }
                            },
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(color: Colors.white),
                          ),
                          border: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.white),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.white),
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        } else {
          return const LoadingScreen();
        }
      },
    );
  }
}
