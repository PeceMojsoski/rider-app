import 'package:flutter/material.dart';
import 'create_interval_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Your Intervals',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: const [
                  ListTile(
                    title: Text('Interval 1'),
                    subtitle: Text('10:00 AM - 11:00 AM'),
                  ),
                  ListTile(
                    title: Text('Interval 2'),
                    subtitle: Text('2:00 PM - 3:30 PM'),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // TODO: Navigate to Create Interval screen
              },
              child: const Text('Create New Interval'),
            ),ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateIntervalScreen()),
          );
        },
        child: const Text('Create New Interval'),
      )
          ],
        ),
      ),
    );
  }
}
