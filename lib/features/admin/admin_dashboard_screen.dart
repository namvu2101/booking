import 'package:flutter/material.dart';
import 'package:new_app/features/admin/create_venue_screen.dart';
import 'package:new_app/shared/widgets/widgets.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreateVenueScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.sports_soccer, color: Colors.green),
              title: const Text('Quản lý Sân (Venues)'),
              subtitle: const Text('Thêm, sửa, xoá địa điểm sân'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Navigate to venue list
              },
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.calendar_month, color: Colors.blue),
              title: const Text('Quản lý Đặt sân'),
              subtitle: const Text('Xem danh sách booking của khách'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Navigate to bookings list
              },
            ),
          ),
          const SizedBox(height: 32),
          AppButton(
            text: 'Đăng xuất',
            type: AppButtonType.outlined,
            textColor: Colors.red,
            onPressed: () {
              // Handle logout
            },
          )
        ],
      ),
    );
  }
}
