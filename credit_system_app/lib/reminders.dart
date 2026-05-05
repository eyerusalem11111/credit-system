import 'package:flutter/material.dart';
import 'api_service.dart';
import 'app_drawer.dart';
import 'footer.dart';
import 'add_reminder.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  final ApiService api = ApiService();
  List<dynamic> reminders = [];

  @override
  void initState() {
    super.initState();
    _loadReminders();
  }

  void _loadReminders() async {
    try {
      final data = await api.getReminders();
      setState(() => reminders = data);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  void _addReminder() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddReminderScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reminders")),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Expanded(
            child: reminders.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: reminders.length,
                    itemBuilder: (context, i) {
                      final reminder = reminders[i];
                      return Card(
                        child: ListTile(
                          title: Text(reminder["title"] ?? "Reminder", style: Theme.of(context).textTheme.titleMedium),
                          subtitle: Text(reminder["date"] ?? "", style: Theme.of(context).textTheme.bodyMedium),
                        ),
                      );
                    },
                  ),
          ),
          const GradientFooter(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addReminder,
        child: const Icon(Icons.add_alarm),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
    );
  }
}
