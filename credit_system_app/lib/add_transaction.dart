import 'package:flutter/material.dart';
import 'api_service.dart';
import 'footer.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final ApiService api = ApiService();
  final TextEditingController amountCtrl = TextEditingController();
  final TextEditingController dateCtrl = TextEditingController();

  void _submitTransaction() async {
    try {
      final result = await api.postTransaction({
        "amount": amountCtrl.text,
        "date": dateCtrl.text,
      });

      if (result["status"] == "success") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Transaction saved successfully")),
        );
        Navigator.pop(context); // return to Transactions screen
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result["message"] ?? "Failed to save transaction")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Transaction")),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: amountCtrl,
                    decoration: const InputDecoration(labelText: "Amount"),
                    keyboardType: TextInputType.number,
                  ),
                  TextField(
                    controller: dateCtrl,
                    decoration: const InputDecoration(labelText: "Date (YYYY-MM-DD)"),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _submitTransaction,
                    child: const Text("Save Transaction"),
                  ),
                ],
              ),
            ),
          ),
          const GradientFooter(),
        ],
      ),
    );
  }
}
