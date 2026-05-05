import 'package:flutter/material.dart';
import 'api_service.dart';
import 'footer.dart';

class AddReminderScreen extends StatefulWidget {
  const AddReminderScreen({super.key});

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {
  final ApiService api = ApiService();
  final TextEditingController titleCtrl = TextEditingController();
  final TextEditingController dateCtrl = TextEditingController();

  void _submitReminder() async {
    try {
      final result = await api.postReminder({
        "title": titleCtrl.text,
        "date": dateCtrl.text,
      });

      if (result["status"] == "success") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Reminder saved successfully")),
        );
        Navigator.pop(context); // return to Reminders screen
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result["message"] ?? "Failed to save reminder")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Reminder")),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(labelText: "Title"),
                  ),
                  TextField(
                    controller: dateCtrl,
                    decoration: const InputDecoration(labelText: "Date (YYYY-MM-DD)"),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _submitReminder,
                    child: const Text("Save Reminder"),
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
