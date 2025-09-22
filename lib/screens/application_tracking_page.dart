import 'package:flutter/material.dart';
import 'package:khedut_sahayak/services/firestore_service.dart';

class ApplicationTrackingPage extends StatefulWidget {
  final String applicationId;
  
  const ApplicationTrackingPage({
    super.key,
    required this.applicationId,
  });

  @override
  State<ApplicationTrackingPage> createState() => _ApplicationTrackingPageState();
}

class _ApplicationTrackingPageState extends State<ApplicationTrackingPage>
    with TickerProviderStateMixin {
  Map<String, dynamic>? application;
  List<Map<String, dynamic>> history = [];
  bool isLoading = true;
  
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadApplicationData();
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
  }

  Future<void> _loadApplicationData() async {
    try {
      final appData = await FirestoreService.getApplicationById(widget.applicationId);
      final historyData = await FirestoreService.getApplicationHistory(widget.applicationId);
      
      if (mounted) {
        setState(() {
          application = appData;
          history = historyData;
          isLoading = false;
        });
        
        _fadeController.forward();
        Future.delayed(const Duration(milliseconds: 200), () {
          _slideController.forward();
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading application: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      case 'under review':
        return Colors.orange;
      case 'pending':
      default:
        return Colors.blue;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Icons.check_circle;
      case 'rejected':
        return Icons.cancel;
      case 'under review':
        return Icons.hourglass_empty;
      case 'pending':
      default:
        return Icons.pending;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Application Tracking'),
          backgroundColor: Colors.green.shade700,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: CircularProgressIndicator(color: Colors.green),
        ),
      );
    }

    if (application == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Application Tracking'),
          backgroundColor: Colors.green.shade700,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Text('Application not found'),
        ),
      );
    }

    final status = application!['status'] ?? 'pending';
    final statusColor = _getStatusColor(status);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Status
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: statusColor,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Track Application',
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
                      statusColor.withAlpha(204),
                      statusColor,
                    ],
                  ),
                ),
                child: Center(
                  child: Icon(
                    _getStatusIcon(status),
                    size: 80,
                    color: Colors.white70,
                  ),
                ),
              ),
            ),
          ),

          // Application Details
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Status Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: statusColor.withAlpha(25),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: statusColor.withAlpha(76)),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              _getStatusIcon(status),
                              size: 50,
                              color: statusColor,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              status.toUpperCase(),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: statusColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              application!['schemeName'] ?? 'Unknown Scheme',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Application Details
                      _buildDetailCard(
                        title: 'Application Details',
                        icon: Icons.description,
                        children: [
                          _buildDetailRow('Application ID', widget.applicationId),
                          _buildDetailRow('Scheme', application!['schemeName'] ?? 'N/A'),
                          _buildDetailRow('Department', application!['department'] ?? 'N/A'),
                          _buildDetailRow('Applicant', application!['fullName'] ?? 'N/A'),
                          _buildDetailRow('Phone', application!['phoneNumber'] ?? 'N/A'),
                          if (application!['submittedAt'] != null)
                            _buildDetailRow(
                              'Submitted',
                              _formatDate(application!['submittedAt'].toDate()),
                            ),
                          if (application!['remarks'] != null)
                            _buildDetailRow('Remarks', application!['remarks']),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Progress Timeline
                      _buildDetailCard(
                        title: 'Application Timeline',
                        icon: Icons.timeline,
                        children: [
                          _buildTimelineItem(
                            'Application Submitted',
                            _formatDate(application!['submittedAt']?.toDate() ?? DateTime.now()),
                            Icons.send,
                            Colors.blue,
                            isCompleted: true,
                          ),
                          _buildTimelineItem(
                            'Under Review',
                            status == 'pending' ? 'In Progress' : 'Completed',
                            Icons.hourglass_empty,
                            Colors.orange,
                            isCompleted: status != 'pending',
                            isActive: status == 'under review',
                          ),
                          _buildTimelineItem(
                            status == 'approved' ? 'Approved' : status == 'rejected' ? 'Rejected' : 'Decision Pending',
                            status == 'approved' || status == 'rejected' 
                                ? _formatDate(application!['updatedAt']?.toDate() ?? DateTime.now())
                                : 'Pending',
                            status == 'approved' ? Icons.check_circle : 
                            status == 'rejected' ? Icons.cancel : Icons.pending,
                            status == 'approved' ? Colors.green : 
                            status == 'rejected' ? Colors.red : Colors.grey,
                            isCompleted: status == 'approved' || status == 'rejected',
                            isActive: false,
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                _loadApplicationData();
                              },
                              icon: const Icon(Icons.refresh),
                              label: const Text('Refresh Status'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green.shade600,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                // Download or view application
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Download feature coming soon')),
                                );
                              },
                              icon: const Icon(Icons.download),
                              label: const Text('Download'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.green.shade600,
                                side: BorderSide(color: Colors.green.shade600),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(25),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.green.shade700),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade700,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.black54,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    {bool isCompleted = false,
    bool isActive = false}
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isCompleted || isActive ? color : Colors.grey.shade300,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isCompleted || isActive ? Colors.white : Colors.grey.shade600,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isCompleted || isActive ? Colors.black87 : Colors.grey.shade600,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
