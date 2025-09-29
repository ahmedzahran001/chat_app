import 'package:chat_app_me/model/message_model.dart';
import 'package:flutter/material.dart';

class ChatBubleMe extends StatelessWidget {
  const ChatBubleMe({super.key, required this.message});
  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      child: Align(
        alignment: Alignment.centerRight,
        child: Container(
          // alignment: Alignment.centerLeft,
          // height: 60,
          // width: 180,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(26),
              topRight: Radius.circular(26),
              topLeft: Radius.circular(26),
            ),
            // gradient: kprimaryColor(),
            color: Colors.black,
          ),
          child: Padding(
            padding:
                const EdgeInsets.only(left: 18, top: 18, bottom: 18, right: 18),
            child: Text(
              message.message,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15.5,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ChatBubleFriend extends StatelessWidget {
  const ChatBubleFriend({super.key, required this.message});
  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          // alignment: Alignment.centerLeft,
          // height: 60,
          // width: 180,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(26),
              topRight: Radius.circular(26),
              topLeft: Radius.circular(26),
            ),
            // gradient: kprimaryColorFriend(),
            color: const Color(0xFF99968F),
          ),
          child: Padding(
            padding:
                const EdgeInsets.only(left: 18, top: 18, bottom: 18, right: 18),
            child: Text(
              message.message,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15.5,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
