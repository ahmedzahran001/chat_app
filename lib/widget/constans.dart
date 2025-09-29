import 'package:flutter/material.dart';

LinearGradient kprimaryColor() {
  return LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Colors.amber[900]!,

      // Colors.cyan[400]!,
      // Colors.cyan[700]!,
      // Colors.blue[600]!,
      // Colors.blue[800]!,
      Colors.cyan[500]!,
    ],
  );
}

LinearGradient kprimaryColorFriend() {
  return LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Colors.grey[500]!,

      // Colors.cyan[400]!,
      // Colors.cyan[700]!,
      // Colors.blue[600]!,
      // Colors.blue[800]!,
      Colors.grey[300]!,
    ],
  );
}

const klogo = 'asset/images/scholar.png';

const kMessagesCollections = 'messages';

const kMessages = 'messages';

const kSentAt = 'sentAt';
