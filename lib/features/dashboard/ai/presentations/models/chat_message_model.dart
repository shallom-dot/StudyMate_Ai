import 'package:studymate_ai/config/utils/enums.dart';

class ChatMessageModel {
  final String message;
  final MessageSender sender;
  final DateTime time;

  final bool typing;

  const ChatMessageModel({
    required this.message,
    required this.sender,
    required this.time,
    this.typing = false,
  });

  ChatMessageModel copyWith({
    String? message,
    bool? typing,
  }) {
    return ChatMessageModel(
      message: message ?? this.message,
      sender: sender,
      time: time,
      typing: typing ?? this.typing,
    );
  }
}