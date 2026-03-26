// SOP Reference: 03-state-management.md
//
// Detail screen reads selectedUser from the controller.
// No API call needed - data already in controller state.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../data/model/user_model.dart';
import '../controllers/user_controller.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserController>();

    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(controller.selectedUser.value?.name ?? 'User Detail')),
      ),
      body: Obx(() {
        final user = controller.selectedUser.value;
        if (user == null) {
          return const Center(child: Text('No user selected'));
        }
        return _buildUserDetail(user);
      }),
    );
  }

  Widget _buildUserDetail(UserModel user) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Profile Header
          CircleAvatar(
            radius: 48,
            backgroundColor: AppColors.primary,
            child: Text(
              (user.name ?? 'U')[0].toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            user.name ?? '',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            '@${user.username ?? ''}',
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),

          // Info Cards
          _buildInfoCard(
            icon: Icons.email_outlined,
            title: 'Email',
            value: user.email ?? '-',
          ),
          _buildInfoCard(
            icon: Icons.phone_outlined,
            title: 'Phone',
            value: user.phone ?? '-',
          ),
          _buildInfoCard(
            icon: Icons.language_outlined,
            title: 'Website',
            value: user.website ?? '-',
          ),
          _buildInfoCard(
            icon: Icons.location_on_outlined,
            title: 'Address',
            value: _formatAddress(user.address),
          ),
          _buildInfoCard(
            icon: Icons.business_outlined,
            title: 'Company',
            value: user.company?.name ?? '-',
            subtitle: user.company?.catchPhrase,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    String? subtitle,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textHint,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatAddress(AddressModel? address) {
    if (address == null) return '-';
    return '${address.street ?? ''}, ${address.suite ?? ''}\n${address.city ?? ''} ${address.zipcode ?? ''}';
  }
}
