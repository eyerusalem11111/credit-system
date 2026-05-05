import 'package:flutter/material.dart';
import 'api_service.dart';
import 'app_drawer.dart';
import 'footer.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final ApiService api = ApiService();
  List<dynamic> users = [];

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  void _loadUsers() async {
    try {
      final data = await api.getUsers();
      setState(() => users = data);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users")),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Expanded(
            child: users.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, i) {
                      final user = users[i];
                      return Card(
                        child: ListTile(
                          title: Text(user["name"] ?? "Unknown", style: Theme.of(context).textTheme.titleMedium),
                          subtitle: Text("Role: ${user["role"] ?? "N/A"}", style: Theme.of(context).textTheme.bodyMedium),
                        ),
                      );
                    },
                  ),
          ),
          const GradientFooter(),
        ],
      ),
    );
  }
}
