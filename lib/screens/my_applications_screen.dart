// TODO Implement this library.
import 'package:flutter/material.dart';

class MyApplicationsScreen extends StatelessWidget {
  const MyApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Applications'),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              title: const Text('Application #1'),
              subtitle: const Text('Status: Pending'),
              onTap: () {
                // Navigate to application details
              },
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('Application #2'),
              subtitle: const Text('Status: Approved'),
              onTap: () {
                // Navigate to application details
              },
            ),
          ),
        ],
      ),
    );
  }
}
