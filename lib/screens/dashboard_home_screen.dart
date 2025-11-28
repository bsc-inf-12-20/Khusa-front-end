import 'package:flutter/material.dart';
import 'send_money_screen.dart';
import 'transaction_details_screen.dart';
import 'request_money_screen.dart';
import 'bills_subscriptions_screen.dart';
import 'investment_screen.dart';

class DashboardHomeScreen extends StatelessWidget {
  const DashboardHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Finance Pro'),
        elevation: 0,
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: const Color(0xFF2563EB),
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total Balance', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  const Text('\$25,480.50', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildQuickAction(context, 'Send', Icons.send, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const SendMoneyScreen()));
                      }),
                      _buildQuickAction(context, 'Request', Icons.call_received, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const RequestMoneyScreen()));
                      }),
                      _buildQuickAction(context, 'Pay Bills', Icons.receipt, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const BillsSubscriptionsScreen()));
                      }),
                      _buildQuickAction(context, 'Invest', Icons.trending_up, () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const InvestmentScreen()));
                      }),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Recent Transactions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _buildTransactionItem(context, 'Amazon Purchase', '-\$89.99', 'Shopping', Icons.shopping_bag),
                  _buildTransactionItem(context, 'Salary Deposit', '+\$3,500.00', 'Income', Icons.trending_up),
                  _buildTransactionItem(context, 'Netflix Subscription', '-\$15.99', 'Entertainment', Icons.movie),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(BuildContext context, String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF2563EB), size: 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(BuildContext context, String title, String amount, String category, IconData icon) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TransactionDetailsScreen())),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: const Color(0xFF2563EB)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(category, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            Text(amount, style: TextStyle(fontWeight: FontWeight.bold, color: amount.startsWith('+') ? Colors.green : Colors.red)),
          ],
        ),
      ),
    );
  }
}
