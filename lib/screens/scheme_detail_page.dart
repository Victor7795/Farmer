import 'package:flutter/material.dart';
import 'package:khedut_sahayak/screens/application_form_page.dart';

class SchemeDetailPage extends StatelessWidget {
  final String schemeId;
  final Map<String, dynamic> scheme;

  const SchemeDetailPage({
    super.key,
    required this.schemeId,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    final lastDate = scheme['lastDate'] != null 
        ? DateTime.fromMillisecondsSinceEpoch(scheme['lastDate'].millisecondsSinceEpoch)
        : null;
    
    final documents = scheme['documents'] != null 
        ? List<String>.from(scheme['documents'])
        : <String>[];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Modern App Bar
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: _getDepartmentColor(scheme['department']),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                scheme['title'] ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      _getDepartmentColor(scheme['department']).withAlpha(204),
                      _getDepartmentColor(scheme['department']),
                    ],
                  ),
                ),
                child: Center(
                  child: Icon(
                    _getDepartmentIcon(scheme['department']),
                    size: 80,
                    color: Colors.white70,
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Department Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: _getDepartmentColor(scheme['department']).withAlpha(25),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _getDepartmentColor(scheme['department']).withAlpha(76),
                      ),
                    ),
                    child: Text(
                      scheme['department'] ?? '',
                      style: TextStyle(
                        color: _getDepartmentColor(scheme['department']),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Description Section
                  _buildSection(
                    'Description',
                    scheme['description'] ?? '',
                    Icons.description,
                  ),

                  const SizedBox(height: 20),

                  // Eligibility Section
                  _buildSection(
                    'Eligibility Criteria',
                    scheme['eligibility'] ?? '',
                    Icons.person_outline,
                  ),

                  const SizedBox(height: 20),

                  // Benefits Section
                  _buildSection(
                    'Benefits',
                    scheme['benefits'] ?? '',
                    Icons.card_giftcard,
                  ),

                  const SizedBox(height: 20),

                  // Last Date Section
                  if (lastDate != null)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.orange.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.schedule, color: Colors.orange.shade600),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Application Deadline',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                _formatDate(lastDate),
                                style: TextStyle(
                                  color: Colors.orange.shade700,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 20),

                  // Documents Required Section
                  if (documents.isNotEmpty) ...[
                    Row(
                      children: [
                        Icon(Icons.folder_open, color: Colors.blue.shade600),
                        const SizedBox(width: 8),
                        const Text(
                          'Documents Required',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue.shade200),
                      ),
                      child: Column(
                        children: documents.map((doc) => 
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                Icon(Icons.check_circle, 
                                     color: Colors.blue.shade600, size: 18),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    doc,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ).toList(),
                      ),
                    ),
                  ],

                  const SizedBox(height: 32),

                  // Apply Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _getDepartmentColor(scheme['department']),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ApplicationFormPage(
                              scheme: scheme,
                              schemeId: schemeId,
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'Apply Now',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.green.shade600),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Text(
            content,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Color _getDepartmentColor(String? department) {
    switch (department) {
      case 'Agriculture':
        return Colors.green;
      case 'Horticulture':
        return Colors.orange;
      case 'Animal Husbandry':
        return Colors.blue;
      case 'Fisheries':
        return Colors.cyan;
      default:
        return Colors.grey;
    }
  }

  IconData _getDepartmentIcon(String? department) {
    switch (department) {
      case 'Agriculture':
        return Icons.agriculture;
      case 'Horticulture':
        return Icons.local_florist;
      case 'Animal Husbandry':
        return Icons.pets;
      case 'Fisheries':
        return Icons.waves;
      default:
        return Icons.business;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
