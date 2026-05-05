import 'package:flutter/material.dart';
import 'api_service.dart';
import 'app_drawer.dart';
import 'footer.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final ApiService api = ApiService();
  List<dynamic> reports = [];

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  void _loadReports() async {
    try {
      final data = await api.getReports();
      setState(() => reports = data);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reports")),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Expanded(
            child: reports.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: reports.length,
                    itemBuilder: (context, i) {
                      final report = reports[i];
                      return Card(
                        child: ListTile(
                          title: Text(report["title"] ?? "Report", style: Theme.of(context).textTheme.titleMedium),
                          subtitle: Text(report["summary"] ?? "", style: Theme.of(context).textTheme.bodyMedium),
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
