import 'package:flutter/material.dart';

class Exercise4AppStructure extends StatefulWidget {
  const Exercise4AppStructure({
    super.key,
    required this.isDark,
    required this.onThemeToggle,
  });

  final bool isDark;
  final ValueChanged<bool> onThemeToggle;

  @override
  State<Exercise4AppStructure> createState() => _Exercise4AppStructureState();
}

class _Exercise4AppStructureState extends State<Exercise4AppStructure> {
  int fabCount = 0;

  void onFabPressed() {
    setState(() => fabCount++);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('FAB tapped!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 4 – App Structure'),
        actions: [
          Switch(value: widget.isDark, onChanged: widget.onThemeToggle),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.widgets_outlined, size: 80),
            const SizedBox(height: 16),
            Text('FAB tapped: $fabCount time(s)'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onFabPressed,
        child: const Icon(Icons.add),
      ),
    );
  }
}