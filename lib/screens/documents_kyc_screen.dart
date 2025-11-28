import 'package:flutter/material.dart';

class DocumentsKycScreen extends StatelessWidget {
  const DocumentsKycScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Documents & KYC'),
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
              const Text('Verification Status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildVerificationLevel('Tier 1', 'Basic Account', 0.5, Colors.green),
              _buildVerificationLevel('Tier 2', 'Full Account', 0.75, Colors.orange),
              _buildVerificationLevel('Tier 3', 'Premium Account', 0.25, Colors.grey),
              const SizedBox(height: 24),
              const Text('Required Documents', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildDocumentStatus('Identity Proof', 'Aadhar Card', true, 'Verified'),
              _buildDocumentStatus('Address Proof', 'Utility Bill', true, 'Verified'),
              _buildDocumentStatus('PAN Card', 'PAN', true, 'Verified'),
              _buildDocumentStatus('Bank Statement', 'Last 3 months', false, 'Pending'),
              const SizedBox(height: 24),
              const Text('Next Steps for Tier 2', style: TextStyle(fontSize: 14, color: Colors.grey)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  border: Border.all(color: Colors.blue[200]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStep('1', 'Submit Bank Statement', true),
                    _buildStep('2', 'Video Verification', false),
                    _buildStep('3', 'Final Approval', false),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Upload Documents', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVerificationLevel(String tier, String description, double progress, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tier, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(description, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
              Text('${(progress * 100).toStringAsFixed(0)}%', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentStatus(String docName, String details, bool isVerified, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(isVerified ? Icons.check_circle : Icons.schedule, color: isVerified ? Colors.green : Colors.orange),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(docName, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(details, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Text(
            status,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isVerified ? Colors.green : Colors.orange),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(String step, String description, bool completed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: completed ? Colors.green : Colors.grey[300],
              shape: BoxShape.circle,
            ),
            child: Text(step, style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              description,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: completed ? Colors.green : Colors.grey,
              ),
            ),
          ),
          if (completed) const Icon(Icons.check, color: Colors.green, size: 18),
        ],
      ),
    );
  }
}
