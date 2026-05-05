import 'package:flutter/material.dart';
import 'api_service.dart';
import 'app_drawer.dart';
import 'footer.dart';
import 'add_transaction.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final ApiService api = ApiService();
  List<dynamic> transactions = [];

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  void _loadTransactions() async {
    try {
      final data = await api.getTransactions();
      setState(() => transactions = data);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  void _addTransaction() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Transactions")),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Expanded(
            child: transactions.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: transactions.length,
                    itemBuilder: (context, i) {
                      final tx = transactions[i];
                      return Card(
                        child: ListTile(
                          title: Text("Amount: ${tx["amount"]}", style: Theme.of(context).textTheme.titleMedium),
                          subtitle: Text("Date: ${tx["date"]}", style: Theme.of(context).textTheme.bodyMedium),
                        ),
                      );
                    },
                  ),
          ),
          const GradientFooter(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTransaction,
        child: const Icon(Icons.add),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
    );
  }
}
