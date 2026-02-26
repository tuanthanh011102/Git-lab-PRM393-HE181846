import 'package:flutter/material.dart';
import '../models/exercise_item.dart';
import '../widgets/exercise_card.dart';
import 'exercise1_core_widgets.dart';
import 'exercise2_input_controls.dart';
import 'exercise3_layout.dart';
import 'exercise4_app_structure.dart';
import 'exercise5_common_fixes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onThemeToggle,
  });

  final bool isDark;
  final ValueChanged<bool> onThemeToggle;

  static const List<ExerciseItem> exercises = [
    ExerciseItem(
      title: 'Exercise 1 – Core Widgets',
      subtitle: 'Text, Image, Icon, Card',
      icon: Icons.widgets_outlined,
      color: Colors.indigo,
    ),
    ExerciseItem(
      title: 'Exercise 2 – Input Controls',
      subtitle: 'Slider, Switch, Radio',
      icon: Icons.tune,
      color: Colors.teal,
    ),
    ExerciseItem(
      title: 'Exercise 3 – Layout',
      subtitle: 'Row, Column, ListView',
      icon: Icons.view_column_outlined,
      color: Colors.deepPurple,
    ),
    ExerciseItem(
      title: 'Exercise 4 – App Structure',
      subtitle: 'Scaffold, AppBar, FAB',
      icon: Icons.architecture,
      color: Colors.blue,
    ),
    ExerciseItem(
      title: 'Exercise 5 – Common Fixes',
      subtitle: 'ListView in Column',
      icon: Icons.bug_report_outlined,
      color: Colors.orange,
    ),
  ];

  void _navigate(BuildContext context, int index) {
    final pages = [
      const Exercise1CoreWidgets(),
      const Exercise2InputControls(),
      const Exercise3Layout(),
      Exercise4AppStructure(isDark: isDark, onThemeToggle: onThemeToggle),
      const Exercise5CommonFixes(),
    ];

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => pages[index]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 – Flutter UI Fundamentals'),
        actions: [
          Switch(value: isDark, onChanged: onThemeToggle),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) => ExerciseCard(
          item: exercises[index],
          onTap: () => _navigate(context, index),
        ),
      ),
    );
  }
}