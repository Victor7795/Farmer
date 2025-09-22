import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ApplicationDetailPage extends StatelessWidget {
  final Map<String, dynamic> application;

  const ApplicationDetailPage({super.key, required this.application});

  @override
  Widget build(BuildContext context) {
    final submittedAt = application['submittedAt'] != null
        ? (application['submittedAt'] is Timestamp 
            ? (application['submittedAt'] as Timestamp).toDate()
            : application['submittedAt'] as DateTime)
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          application['schemeTitle'] ?? 'Application Details',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(
                    (application['status'] ?? 'Pending').toUpperCase(),
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: _getStatusColor(
                    application['status'] ?? 'pending',
                  ),
                ),
                if (application['id'] != null)
                  Text(
                    "ID: ${application['id']}",
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
              ],
            ),
            const SizedBox(height: 16),

            // Applicant name
            if (application['applicantName'] != null) ...[
              const Text(
                "Applicant",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(application['applicantName']),
              const SizedBox(height: 12),
            ],

            // Department
            if (application['department'] != null) ...[
              const Text(
                "Department",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(application['department']),
              const SizedBox(height: 12),
            ],

            // Submitted date
            if (submittedAt != null) ...[
              const Text(
                "Submitted At",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "${submittedAt.day}/${submittedAt.month}/${submittedAt.year}",
              ),
              const SizedBox(height: 12),
            ],

            // Scheme Title
            const Text(
              "Scheme Title",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(application['schemeTitle'] ?? 'N/A'),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
