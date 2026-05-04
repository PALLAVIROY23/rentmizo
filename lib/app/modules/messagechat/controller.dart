import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../data/model/messagechat.dart';

class MessagechatController extends GetxController {
  static const Color primary = Color(0xFF15803D);

  final String senderName = Get.arguments?['senderName'] ?? 'Property Admin';
  final String senderInitials = Get.arguments?['senderInitials'] ?? 'PA';
  final bool isOnline = Get.arguments?['isOnline'] ?? true;

  final textController = TextEditingController();
  final scrollController = ScrollController();
  final messageText = ''.obs;
  final isTyping = false.obs;

  final ImagePicker _picker = ImagePicker();

  final RxList<ChatMessage> messages = <ChatMessage>[
    ChatMessage(
      id: '1',
      text: 'Hello! How can I help you today?',
      isMe: false,
      time: DateTime.now().subtract(const Duration(minutes: 30)),
      status: MessageStatus.read,
      type: ChatMessageType.text,
    ),
  ].obs;

  void onTextChanged(String value) => messageText.value = value;

  void sendMessage() {
    final text = textController.text.trim();
    if (text.isEmpty) return;

    final newMsg = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isMe: true,
      time: DateTime.now(),
      status: MessageStatus.sending,
      type: ChatMessageType.text,
    );

    _addAndProcessMessage(newMsg);
    textController.clear();
    messageText.value = '';
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        _sendMediaMessage(image.path, ChatMessageType.image, text: 'Image');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image: $e');
    }
  }

  Future<void> pickVideo() async {
    try {
      final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);
      if (video != null) {
        _sendMediaMessage(video.path, ChatMessageType.video, text: 'Video');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick video: $e');
    }
  }

  Future<void> pickDocument() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt'],
      );

      if (result != null) {
        _sendMediaMessage(result.files.single.path!, ChatMessageType.document, 
            text: result.files.single.name);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick document: $e');
    }
  }

  void _sendMediaMessage(String path, ChatMessageType type, {String? text}) {
    final newMsg = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      mediaUrl: path,
      isMe: true,
      time: DateTime.now(),
      status: MessageStatus.sending,
      type: type,
    );

    _addAndProcessMessage(newMsg);
  }

  void _addAndProcessMessage(ChatMessage newMsg) {
    messages.add(newMsg);
    _scrollToBottom();

    Future.delayed(const Duration(milliseconds: 1000), () {
      final index = messages.indexWhere((m) => m.id == newMsg.id);
      if (index != -1) {
        messages[index] = ChatMessage(
          id: newMsg.id,
          text: newMsg.text,
          mediaUrl: newMsg.mediaUrl,
          isMe: newMsg.isMe,
          time: newMsg.time,
          status: MessageStatus.delivered,
          type: newMsg.type,
        );
        messages.refresh();
      }
    });

    if (newMsg.isMe) {
      _simulateReply();
    }
  }

  void _simulateReply() {
    Future.delayed(const Duration(seconds: 2), () {
      isTyping.value = true;
      _scrollToBottom();
      Future.delayed(const Duration(seconds: 2), () {
        isTyping.value = false;
        messages.add(ChatMessage(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          text: 'Received! Let me check that for you.',
          isMe: false,
          time: DateTime.now(),
          status: MessageStatus.sent,
          type: ChatMessageType.text,
        ));
        _scrollToBottom();
      });
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String formatTime(DateTime time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  @override
  void onClose() {
    textController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
