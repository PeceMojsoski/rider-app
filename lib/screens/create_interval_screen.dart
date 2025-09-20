import 'package:flutter/material.dart';

class CreateIntervalScreen extends StatefulWidget {
  const CreateIntervalScreen({super.key});

  @override
  State<CreateIntervalScreen> createState() => _CreateIntervalScreenState();
}

class _CreateIntervalScreenState extends State<CreateIntervalScreen> {
  final _titleController = TextEditingController();
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;

  Future<void> _pickTime(bool isStart) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  void _saveInterval() {
    // TODO: Save to Firebase
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Interval saved!')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Interval')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () => _pickTime(true),
                  child: Text(_startTime == null
                      ? 'Pick Start Time'
                      : 'Start: ${_startTime!.format(context)}'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _pickTime(false),
                  child: Text(_endTime == null
                      ? 'Pick End Time'
                      : 'End: ${_endTime!.format(context)}'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveInterval,
              child: const Text('Save Interval'),
            ),
          ],
        ),
      ),
    );
  }
}