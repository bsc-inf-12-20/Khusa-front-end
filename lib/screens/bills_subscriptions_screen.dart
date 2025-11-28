import 'package:flutter/material.dart';

class BillsSubscriptionsScreen extends StatelessWidget {
  const BillsSubscriptionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bills & Subscriptions'),
        elevation: 0,
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF2563EB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Monthly Bills', style: TextStyle(color: Colors.white70, fontSize: 14)),
                    const SizedBox(height: 8),
                    const Text('\$1,250.00', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('12 bills upcoming', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text('Subscriptions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildBill('Netflix', '\$15.99', 'Monthly', true, Icons.movie),
              _buildBill('Spotify', '\$9.99', 'Monthly', true, Icons.music_note),
              _buildBill('Cloud Storage', '\$9.99', 'Monthly', true, Icons.cloud),
              _buildBill('Gym Membership', '\$49.99', 'Monthly', false, Icons.fitness_center),
              const SizedBox(height: 24),
              const Text('Utility Bills', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildBill('Electricity', '\$125.00', 'Due: 25 Nov', false, Icons.flash_on),
              _buildBill('Internet', '\$60.00', 'Due: 28 Nov', false, Icons.wifi),
              _buildBill('Water', '\$45.00', 'Due: 30 Nov', false, Icons.water_drop),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBill(String name, String amount, String frequency, bool active, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
      ),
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
            Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(frequency, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: const TextStyle(fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: active ? Colors.green[100] : Colors.orange[100],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  active ? 'Active' : 'Pending',
                  style: TextStyle(fontSize: 10, color: active ? Colors.green : Colors.orange),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
