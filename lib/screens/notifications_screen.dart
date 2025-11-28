import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications'), backgroundColor: const Color(0xFF2563EB)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildNotification('Payment Received', 'You received \$500 from John', '2 hours ago', Icons.payment),
            _buildNotification('New Login', 'New login from Chrome on Windows', '1 day ago', Icons.login),
            _buildNotification('Offer', 'Get 5% cashback this weekend', '3 days ago', Icons.local_offer),
            const Spacer(),
            SizedBox(width: double.infinity, height: 56, child: OutlinedButton(onPressed: () {}, child: const Text('Clear All'))),
          ],
        ),
      ),
    );
  }

  Widget _buildNotification(String title, String body, String time, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!), borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8)), child: Icon(icon, color: Colors.blue)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), Text(body, style: const TextStyle(fontSize: 12, color: Colors.grey))])),
          Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}
