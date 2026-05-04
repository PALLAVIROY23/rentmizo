enum MessageStatus { sending, sent, delivered, read }
enum ChatMessageType { text, document, image, video }

class ChatMessage {
  final String id;
  final String? text;
  final String? mediaUrl;
  final bool isMe;
  final DateTime time;
  final MessageStatus status;
  final ChatMessageType type;

  const ChatMessage({
    required this.id,
    this.text,
    this.mediaUrl,
    required this.isMe,
    required this.time,
    this.status = MessageStatus.sent,
    this.type = ChatMessageType.text,
  });
}
