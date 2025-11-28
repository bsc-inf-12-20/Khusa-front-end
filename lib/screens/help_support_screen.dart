import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        elevation: 0,
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Frequently Asked Questions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ExpansionTile(title: const Text('How to reset password?'), children: [Padding(padding: const EdgeInsets.all(12), child: const Text('Go to settings > change password'))]),
            ExpansionTile(title: const Text('How to contact support?'), children: [Padding(padding: const EdgeInsets.all(12), child: const Text('Use the support chat or email support@financepro.com'))]),
            ExpansionTile(title: const Text('How to link a bank?'), children: [Padding(padding: const EdgeInsets.all(12), child: const Text('Go to link accounts and follow the instructions'))]),
            const SizedBox(height: 24),
            const Text('Contact Us', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildContactRow(Icons.chat, 'Chat with us', '24/7 support'),
            _buildContactRow(Icons.email, 'Email', 'support@financepro.com'),
            _buildContactRow(Icons.phone, 'Call us', '+1 800 555 0100'),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2563EB), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: const Text('Start Chat', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8)), child: Icon(icon, color: Colors.blue)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey))])),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}
