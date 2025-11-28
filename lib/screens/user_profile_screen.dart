import 'package:flutter/material.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        elevation: 0,
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, size: 60, color: Color(0xFF2563EB)),
              ),
              const SizedBox(height: 16),
              const Text('John Doe', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const Text('john.doe@email.com', style: TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildProfileRow('Account Number', '1234567890', true),
                    _buildProfileRow('Account Type', 'Savings', true),
                    _buildProfileRow('Phone', '+1 234 567 8900', true),
                    _buildProfileRow('DOB', '15 Jan, 1990', true),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text('Security & Privacy', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildMenuOption('Change Password', Icons.lock, () {}),
              _buildMenuOption('Two-Factor Authentication', Icons.security, () {}),
              _buildMenuOption('Privacy Settings', Icons.privacy_tip, () {}),
              _buildMenuOption('Linked Devices', Icons.devices, () {}),
              const SizedBox(height: 24),
              const Text('Account', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildMenuOption('Documents & KYC', Icons.description, () {}),
              _buildMenuOption('Account Statements', Icons.receipt, () {}),
              _buildMenuOption('Help & Support', Icons.help, () {}),
              _buildMenuOption('Logout', Icons.logout, () {}),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileRow(String label, String value, bool isEditable) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Row(
            children: [
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
              if (isEditable) ...[
                const SizedBox(width: 8),
                const Icon(Icons.edit, size: 16, color: Colors.grey),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuOption(String title, IconData icon, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Colors.blue),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}
