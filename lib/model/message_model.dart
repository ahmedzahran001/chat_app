import 'package:chat_app_me/widget/constans.dart';

class MessageModel {
  final String message;
  final String sender;

  MessageModel(this.message, this.sender);

  factory MessageModel.fromJson(jsonData) {
    return MessageModel(jsonData[kMessages], jsonData['sender']);
  }
}
