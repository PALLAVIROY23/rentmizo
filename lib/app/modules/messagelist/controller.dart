import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/model/message.dart';
import '../../routes/app_pages.dart';

class MessageslistController extends GetxController {
  static const Color primary = Color(0xFF15803D);

  final searchController = TextEditingController();
  final searchQuery = ''.obs;
  final selectedFilter = 'All'.obs;

  final filters = ['All', 'Unread', 'Admin', 'Maintenance'];

  final RxList<MessageModel> allMessages = <MessageModel>[
    const MessageModel(
      id: '1',
      senderName: 'Property Admin',
      senderInitials: 'PA',
      lastMessage: 'Your rent payment has been confirmed.',
      time: '9:45 AM',
      unreadCount: 2,
      isOnline: true,
      type: MessageType.text,
    ),
    const MessageModel(
      id: '2',
      senderName: 'Maintenance Team',
      senderInitials: 'MT',
      lastMessage: 'Your plumbing request is scheduled.',
      time: 'Yesterday',
      unreadCount: 1,
      isOnline: false,
      type: MessageType.text,
    ),
    const MessageModel(
      id: '3',
      senderName: 'John Smith',
      senderInitials: 'JS',
      lastMessage: 'Please find the invoice attached.',
      time: 'Mon',
      unreadCount: 0,
      isOnline: true,
      type: MessageType.document,
    ),
    const MessageModel(
      id: '4',
      senderName: 'Security Desk',
      senderInitials: 'SD',
      lastMessage: 'Visitor pass approved for Saturday.',
      time: 'Sun',
      unreadCount: 0,
      isOnline: false,
      type: MessageType.text,
    ),
    const MessageModel(
      id: '5',
      senderName: 'Lease Office',
      senderInitials: 'LO',
      lastMessage: 'Your lease renewal documents are ready.',
      time: '12 May',
      unreadCount: 3,
      isOnline: true,
      type: MessageType.document,
    ),
    const MessageModel(
      id: '6',
      senderName: 'Cleaning Staff',
      senderInitials: 'CS',
      lastMessage: 'Scheduled cleaning done for unit 4B.',
      time: '10 May',
      unreadCount: 0,
      isOnline: false,
      type: MessageType.text,
    ),
    const MessageModel(
      id: '7',
      senderName: 'Parking Management',
      senderInitials: 'PM',
      lastMessage: 'Your parking slot has been assigned.',
      time: '8 May',
      unreadCount: 0,
      isOnline: false,
      type: MessageType.text,
    ),
  ].obs;

  List<MessageModel> get filteredMessages {
    List<MessageModel> result = allMessages;

    // Filter tab
    if (selectedFilter.value == 'Unread') {
      result = result.where((m) => m.unreadCount > 0).toList();
    } else if (selectedFilter.value == 'Admin') {
      result = result
          .where((m) =>
      m.senderName.toLowerCase().contains('admin') ||
          m.senderName.toLowerCase().contains('office') ||
          m.senderName.toLowerCase().contains('lease'))
          .toList();
    } else if (selectedFilter.value == 'Maintenance') {
      result = result
          .where((m) =>
      m.senderName.toLowerCase().contains('maintenance') ||
          m.senderName.toLowerCase().contains('cleaning') ||
          m.senderName.toLowerCase().contains('security'))
          .toList();
    }

    // Search
    if (searchQuery.value.isNotEmpty) {
      result = result
          .where((m) =>
      m.senderName
          .toLowerCase()
          .contains(searchQuery.value.toLowerCase()) ||
          m.lastMessage
              .toLowerCase()
              .contains(searchQuery.value.toLowerCase()))
          .toList();
    }

    return result;
  }

  int get totalUnread =>
      allMessages.fold(0, (sum, m) => sum + m.unreadCount);

  void onSearchChanged(String value) => searchQuery.value = value;

  void onFilterChanged(String filter) => selectedFilter.value = filter;

  void onMessageTap(MessageModel message) {
    Get.toNamed(
      Routes.MESSAGECHAT,
      arguments: {
        'senderName': message.senderName,
        'senderInitials': message.senderInitials,
        'isOnline': message.isOnline,
      },
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
