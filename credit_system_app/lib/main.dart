import 'package:flutter/material.dart';
import 'login.dart';
import 'dashboard.dart';
import 'users.dart';
import 'transactions.dart';
import 'reminders.dart';
import 'reports.dart';

void main() {
  runApp(const CreditSystemApp());
}

class CreditSystemApp extends StatelessWidget {
  const CreditSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Credit System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.tealAccent),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
        ),
        cardTheme: const CardThemeData(   // ✅ fixed type
          color: Colors.white,
          elevation: 4,
          margin: EdgeInsets.all(8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
        textTheme: const TextTheme(
          titleMedium: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/users': (context) => const UsersScreen(),
        '/transactions': (context) => const TransactionsScreen(),
        '/reminders': (context) => const RemindersScreen(),
        '/reports': (context) => const ReportsScreen(),
      },
    );
  }
}
