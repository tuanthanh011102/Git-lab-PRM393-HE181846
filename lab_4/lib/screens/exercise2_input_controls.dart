import 'package:flutter/material.dart';

class Exercise2InputControls extends StatefulWidget {
  const Exercise2InputControls({super.key});

  @override
  State<Exercise2InputControls> createState() => _Exercise2InputControlsState();
}

class _Exercise2InputControlsState extends State<Exercise2InputControls> {
  double sliderValue = 50;
  bool isActive = false;
  String? selectedGenre;
  DateTime? selectedDate;

  final genres = ['Action', 'Comedy', 'Drama', 'Sci-Fi'];

  Future<void> openDatePicker() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 2 – Input Controls'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Rating (Slider)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Slider(
              value: sliderValue,
              min: 0,
              max: 100,
              divisions: 100,
              label: sliderValue.round().toString(),
              onChanged: (v) => setState(() => sliderValue = v),
            ),
            Text('Current value: ${sliderValue.round()}'),
            const Divider(height: 32),
            SwitchListTile(
              title: const Text('Is movie active?'),
              value: isActive,
              onChanged: (v) => setState(() => isActive = v),
            ),
            const Divider(height: 32),
            const Text('Genre',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...genres.map(
                  (g) => RadioListTile<String>(
                title: Text(g),
                value: g,
                groupValue: selectedGenre,
                onChanged: (v) => setState(() => selectedGenre = v),
              ),
            ),
            Text('Selected genre: ${selectedGenre ?? "None"}'),
            const Divider(height: 32),
            ElevatedButton(
              onPressed: openDatePicker,
              child: const Text('Open Date Picker'),
            ),
            const SizedBox(height: 8),
            Text(
              selectedDate == null
                  ? 'No date selected'
                  : 'Selected date: ${selectedDate!.toLocal().toString().split(" ")[0]}',
            ),
          ],
        ),
      ),
    );
  }
}