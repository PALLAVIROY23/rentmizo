class MessageModel {
  final String id;
  final String senderName;
  final String senderInitials;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isOnline;
  final MessageType type;

  const MessageModel({
    required this.id,
    required this.senderName,
    required this.senderInitials,
    required this.lastMessage,
    required this.time,
    this.unreadCount = 0,
    this.isOnline = false,
    this.type = MessageType.text,
  });
}

enum MessageType { text, image, document }