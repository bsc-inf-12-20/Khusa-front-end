import 'package:flutter/material.dart';

class AccountStatementsScreen extends StatelessWidget {
  const AccountStatementsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Statements'),
        elevation: 0,
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Period', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text('Last 30 days'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text('Last 6 months'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Available Statements', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildStatementItem('Statement - Nov 2023', 'PDF • 150 KB'),
            _buildStatementItem('Statement - Oct 2023', 'PDF • 143 KB'),
            _buildStatementItem('Statement - Sep 2023', 'PDF • 160 KB'),
            const SizedBox(height: 24),
            const Text('Older Statements', style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 12),
            _buildStatementItem('Statement - Aug 2023', 'PDF • 120 KB'),
            _buildStatementItem('Statement - Jul 2023', 'PDF • 110 KB'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatementItem(String title, String meta) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.picture_as_pdf, color: Colors.red),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(meta, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Download'),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2563EB)),
          ),
        ],
      ),
    );
  }
}
