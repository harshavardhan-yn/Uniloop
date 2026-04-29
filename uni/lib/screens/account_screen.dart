import 'package:flutter/material.dart';

// ==========================================
// ACCOUNT SCREEN
// ==========================================
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),
            const CircleAvatar(radius: 50, backgroundColor: Colors.teal, child: Icon(Icons.person, size: 50, color: Colors.white)),
            const SizedBox(height: 16),
            const Text('HARSHAVARDHAN Y N', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('CSE Student | 2nd Year', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),
            _buildAccountOption(Icons.edit, 'Edit Profile'),
            _buildAccountOption(Icons.notifications, 'Notifications'),
            _buildAccountOption(Icons.settings, 'Settings'),
            _buildAccountOption(Icons.help_outline, 'Help & Support'),
            const Spacer(),
            _buildAccountOption(Icons.logout, 'Logout', color: Colors.red),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountOption(IconData icon, String title, {Color color = Colors.black}) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }
}