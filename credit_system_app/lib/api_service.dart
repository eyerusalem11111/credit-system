import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "http://localhost/credit-system/backend/api";

  // ✅ Login
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );
    return jsonDecode(response.body);
  }

  // ✅ Users
  Future<List<dynamic>> getUsers() async {
    final response = await http.get(Uri.parse("$baseUrl/users.php"));
    return jsonDecode(response.body);
  }

  // ✅ Transactions
  Future<List<dynamic>> getTransactions() async {
    final response = await http.get(Uri.parse("$baseUrl/transactions.php"));
    return jsonDecode(response.body);
  }

  // ✅ Reminders
  Future<List<dynamic>> getReminders() async {
    final response = await http.get(Uri.parse("$baseUrl/reminders.php"));
    return jsonDecode(response.body);
  }

  // ✅ Reports
  Future<List<dynamic>> getReports() async {
    final response = await http.get(Uri.parse("$baseUrl/reports.php"));
    return jsonDecode(response.body);
  }

  // ✅ Add Transaction
  Future<Map<String, dynamic>> postTransaction(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse("$baseUrl/transactions.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
    return jsonDecode(response.body);
  }

  // ✅ Add Reminder
  Future<Map<String, dynamic>> postReminder(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse("$baseUrl/reminders.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
    return jsonDecode(response.body);
  }
}
