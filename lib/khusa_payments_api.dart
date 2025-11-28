import 'package:http/http.dart' as http;

class KhusaPaymentsApi {
  final String apiKey;
  final String baseUrl;

  KhusaPaymentsApi({required this.apiKey, this.baseUrl = 'https://api.khusa.com'});

  Future<http.Response> createPayment({
    required double amount,
    required String currency,
    required String recipient,
  }) {
    return http.post(
      Uri.parse('$baseUrl/payments'),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: '{"amount":$amount,"currency":"$currency","recipient":"$recipient"}',
    );
  }

  Future<http.Response> getPaymentStatus(String paymentId) {
    return http.get(
      Uri.parse('$baseUrl/payments/$paymentId'),
      headers: {
        'Authorization': 'Bearer $apiKey',
      },
    );
  }

  // Add more methods as needed: refund, listPayments, etc.
}
