import 'package:flutter/material.dart';
import 'app_drawer.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      drawer: const AppDrawer(),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: const [
          _DashboardCard(title: "Users", icon: Icons.people, route: "/users"),
          _DashboardCard(title: "Transactions", icon: Icons.attach_money, route: "/transactions"),
          _DashboardCard(title: "Reminders", icon: Icons.alarm, route: "/reminders"),
          _DashboardCard(title: "Reports", icon: Icons.bar_chart, route: "/reports"),
        ],
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String route;

  const _DashboardCard({required this.title, required this.icon, required this.route});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () => Navigator.pushReplacementNamed(context, route),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 50, color: Theme.of(context).colorScheme.secondary),
              const SizedBox(height: 10),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        ),
      ),
    );
  }
}
