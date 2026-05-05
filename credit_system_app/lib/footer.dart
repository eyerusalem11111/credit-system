import 'package:flutter/material.dart';

class GradientFooter extends StatelessWidget {
  const GradientFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueGrey, Colors.tealAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Text(
          "© 2026 Credit System",
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
      ),
    );
  }
}
