import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).primaryColor),
            child: const Text(
              "Credit System Menu",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          ListTile(title: const Text("Dashboard"), onTap: () => Navigator.pushReplacementNamed(context, "/dashboard")),
          ListTile(title: const Text("Users"), onTap: () => Navigator.pushReplacementNamed(context, "/users")),
          ListTile(title: const Text("Transactions"), onTap: () => Navigator.pushReplacementNamed(context, "/transactions")),
          ListTile(title: const Text("Reminders"), onTap: () => Navigator.pushReplacementNamed(context, "/reminders")),
          ListTile(title: const Text("Reports"), onTap: () => Navigator.pushReplacementNamed(context, "/reports")),
          const Divider(),
          ListTile(
            title: const Text("Logout"),
            leading: const Icon(Icons.logout),
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(context, "/login", (route) => false);
            },
          ),
        ],
      ),
    );
  }
}
