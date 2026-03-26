// SOP Reference: 03-state-management.md, 07-routing-and-navigation.md
//
// Screen is thin - delegates all logic to controller.
// Uses Obx for reactive rebuilds scoped to the smallest widget tree.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/routes/app_routes.dart';
import '../controllers/user_controller.dart';
import '../widgets/user_card_widget.dart';

class UserListScreen extends StatelessWidget {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.fetchUsers,
          ),
        ],
      ),
      body: Obx(() => _buildBody(controller)),
    );
  }

  Widget _buildBody(UserController controller) {
    final state = controller.userListState.value;

    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.isError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.error),
            const SizedBox(height: 16),
            const Text(
              'Failed to load users',
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: controller.fetchUsers,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.isSuccess && controller.userList.isEmpty) {
      return const Center(
        child: Text(
          'No users found',
          style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: controller.fetchUsers,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: controller.userList.length,
        itemBuilder: (context, index) {
          final user = controller.userList[index];
          return UserCardWidget(
            user: user,
            onTap: () {
              controller.selectUser(user);
              Get.toNamed(AppRoutes.userDetail);
            },
          );
        },
      ),
    );
  }
}
