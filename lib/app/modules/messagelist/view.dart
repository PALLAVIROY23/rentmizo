import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/model/message.dart';
import 'controller.dart';


class MessagelistView extends GetView<MessageslistController> {
  const MessagelistView({super.key});

  static const Color primary = Color(0xFF15803D);
  static const Color primaryLight = Color(0xFFDCFCE7);
  static const Color bgColor = Color(0xFFF6F8FD);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MessageslistController>(
      init: MessageslistController(),
      builder: (ctrl) {
        return Scaffold(
          backgroundColor: bgColor,
          body: SafeArea(
            child: Column(
              children: [
                _buildSearchBar(ctrl),
                _buildFilterChips(ctrl),
                _buildUnreadBanner(ctrl),
                Expanded(child: _buildMessageList(ctrl)),
              ],
            ),
          ),
          floatingActionButton: _buildFAB(),
        );
      },
    );
  }

  /// Search Bar
  Widget _buildSearchBar(MessageslistController ctrl) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          controller: ctrl.searchController,
          onChanged: ctrl.onSearchChanged,
          style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A2E)),
          decoration: InputDecoration(
            hintText: 'Search messages...',
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            prefixIcon: Icon(Icons.search_rounded,
                color: Colors.grey.shade400, size: 20),
            suffixIcon: Obx(
                  () => ctrl.searchQuery.value.isNotEmpty
                  ? GestureDetector(
                onTap: () {
                  ctrl.searchController.clear();
                  ctrl.onSearchChanged('');
                },
                child: Icon(Icons.close_rounded,
                    color: Colors.grey.shade400, size: 18),
              )
                  : const SizedBox.shrink(),
            ),
            border: InputBorder.none,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }

  /// Filter Chips
  Widget _buildFilterChips(MessageslistController ctrl) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: ctrl.filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, index) {
          final filter = ctrl.filters[index];
          return Obx(
                () {
              final isSelected = ctrl.selectedFilter.value == filter;
              return GestureDetector(
                onTap: () => ctrl.onFilterChanged(filter),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? primary : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? primary : Colors.grey.shade200,
                    ),
                    boxShadow: isSelected
                        ? [
                      BoxShadow(
                        color: primary.withOpacity(0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      )
                    ]
                        : [],
                  ),
                  child: Text(
                    filter,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey.shade600,
                      fontSize: 13,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// Unread Banner
  Widget _buildUnreadBanner(MessageslistController ctrl) {
    return Obx(() {
      if (ctrl.totalUnread == 0) return const SizedBox.shrink();
      return Container(
        margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: primaryLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: primary.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            const Icon(Icons.mark_email_unread_rounded,
                color: primary, size: 18),
            const SizedBox(width: 8),
            Text(
              '${ctrl.totalUnread} unread messages',
              style: const TextStyle(
                color: primary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {},
              child: const Text(
                'Mark all read',
                style: TextStyle(
                  color: primary,
                  fontSize: 12,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  /// Message List
  Widget _buildMessageList(MessageslistController ctrl) {
    return Obx(() {
      final messages = ctrl.filteredMessages;

      if (messages.isEmpty) {
        return _buildEmptyState();
      }

      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
        itemCount: messages.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, index) => _buildMessageTile(messages[index], ctrl),
      );
    });
  }

  /// Message Tile
  Widget _buildMessageTile(MessageModel msg, MessageslistController ctrl) {
    final hasUnread = msg.unreadCount > 0;

    return GestureDetector(
      onTap: () => ctrl.onMessageTap(msg),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: hasUnread
                ? primary.withOpacity(0.25)
                : Colors.grey.shade100,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            _buildAvatar(msg),
            const SizedBox(width: 12),
            Expanded(child: _buildMessageContent(msg)),
            const SizedBox(width: 8),
            _buildRightSection(msg),
          ],
        ),
      ),
    );
  }

  /// Avatar
  Widget _buildAvatar(MessageModel msg) {
    return Stack(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: primaryLight,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
            child: Text(
              msg.senderInitials,
              style: const TextStyle(
                color: primary,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        if (msg.isOnline)
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: const Color(0xFF22C55E),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }

  /// Message Content
  Widget _buildMessageContent(MessageModel msg) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          msg.senderName,
          style: TextStyle(
            fontSize: 14,
            fontWeight:
            msg.unreadCount > 0 ? FontWeight.bold : FontWeight.w600,
            color: const Color(0xFF1A1A2E),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            if (msg.type == MessageType.document)
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Icon(Icons.attach_file_rounded,
                    size: 13, color: Colors.grey.shade400),
              ),
            Expanded(
              child: Text(
                msg.lastMessage,
                style: TextStyle(
                  fontSize: 12,
                  color: msg.unreadCount > 0
                      ? Colors.grey.shade700
                      : Colors.grey.shade400,
                  fontWeight: msg.unreadCount > 0
                      ? FontWeight.w500
                      : FontWeight.normal,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Right Section (time + badge)
  Widget _buildRightSection(MessageModel msg) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          msg.time,
          style: TextStyle(
            fontSize: 11,
            color: msg.unreadCount > 0 ? primary : Colors.grey.shade400,
            fontWeight: msg.unreadCount > 0
                ? FontWeight.w600
                : FontWeight.normal,
          ),
        ),
        const SizedBox(height: 6),
        if (msg.unreadCount > 0)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${msg.unreadCount}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        else
          const SizedBox(height: 20),
      ],
    );
  }

  /// Empty State
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: primaryLight,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.chat_bubble_outline_rounded,
              color: primary,
              size: 38,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No messages found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Try a different filter or search term',
            style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }

  /// FAB
  Widget _buildFAB() {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: primary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: const Icon(Icons.edit_rounded, color: Colors.white),
    );
  }
}