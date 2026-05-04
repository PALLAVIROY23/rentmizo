import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

enum RequestStatus { all, pending, inProgress, resolved }

class MaintenanceRequest {
  final String id;
  final String title;
  final String description;
  final String category;
  final String ticketNumber;
  final String timeAgo;
  final String priority; // 'Low', 'Medium', 'High Priority'
  final RequestStatus status;

  MaintenanceRequest({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.ticketNumber,
    required this.timeAgo,
    required this.priority,
    required this.status,
  });
}

class MaintenanceController extends GetxController {
  final selectedFilter = RequestStatus.all.obs;

  final allRequests = <MaintenanceRequest>[
    MaintenanceRequest(
      id: '1',
      title: 'Leaking faucet in kitchen',
      description: 'The kitchen faucet has been dripping constantly for the past 2 days.',
      category: 'Plumbing',
      ticketNumber: '#MT-1247',
      timeAgo: '2h ago',
      priority: 'Medium',
      status: RequestStatus.inProgress,
    ),
    MaintenanceRequest(
      id: '2',
      title: 'Light fixture replacement',
      description: 'Bedroom ceiling light stopped working.',
      category: 'Electrical',
      ticketNumber: '#MT-1235',
      timeAgo: '1w ago',
      priority: 'Low',
      status: RequestStatus.resolved,
    ),
    MaintenanceRequest(
      id: '3',
      title: 'AC not cooling properly',
      description: 'Air conditioning unit is running but not cooling the room effectively.',
      category: 'HVAC',
      ticketNumber: '#MT-1220',
      timeAgo: '3d ago',
      priority: 'High Priority',
      status: RequestStatus.pending,
    ),
    MaintenanceRequest(
      id: '4',
      title: 'Broken window latch',
      description: 'Living room window latch is broken and cannot be secured.',
      category: 'General',
      ticketNumber: '#MT-1210',
      timeAgo: '5d ago',
      priority: 'Medium',
      status: RequestStatus.pending,
    ),
  ].obs;

  List<MaintenanceRequest> get filteredRequests {
    if (selectedFilter.value == RequestStatus.all) return allRequests;
    return allRequests.where((r) => r.status == selectedFilter.value).toList();
  }

  int get totalRequests => allRequests.length;

  void setFilter(RequestStatus status) {
    selectedFilter.value = status;
  }

  void addNewRequest() {
    // Placeholder for new request dialog
    Get.snackbar(
      'New Request',
      'New maintenance request form coming soon!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF16A34A),
      colorText: const Color(0xFFFFFFFF),
      borderRadius: 16,
      margin: const EdgeInsets.all(16),
    );
  }
}