import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:khedut_sahayak/screens/application_detail_page.dart';
import 'package:khedut_sahayak/screens/application_tracking_page.dart';
import 'package:khedut_sahayak/services/firestore_service.dart';

class ApplicationPage extends StatefulWidget {
  const ApplicationPage({super.key});

  @override
  State<ApplicationPage> createState() => _ApplicationPageState();
}

class _ApplicationPageState extends State<ApplicationPage>
    with TickerProviderStateMixin {
  String? selectedYear;
  String? selectedDepartment;
  final TextEditingController searchController = TextEditingController();
  List<Map<String, dynamic>> applications = [];
  bool isLoading = true;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final List<String> years = ["2025", "2024", "2023", "2022"];
  final List<String> departments = [
    "Agriculture",
    "Horticulture",
    "Animal Husbandry",
    "Fisheries",
  ];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadApplications();
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.elasticOut),
        );
  }

  Future<void> _loadApplications() async {
    try {
      final data = await FirestoreService.getUserApplications();
      if (mounted) {
        setState(() {
          applications = data;
          isLoading = false;
        });
        // Start animations after data is loaded
        _fadeController.forward();
        _slideController.forward();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get filteredApplications {
    return applications.where((app) {
      final matchesSearch =
          searchController.text.isEmpty ||
          (app['schemeTitle'] ?? '').toString().toLowerCase().contains(
            searchController.text.toLowerCase(),
          ) ||
          (app['applicantName'] ?? '').toString().toLowerCase().contains(
            searchController.text.toLowerCase(),
          );

      final matchesYear =
          selectedYear == null ||
          (app['year'] ?? '').toString() == selectedYear;
      final matchesDepartment =
          selectedDepartment == null ||
          (app['department'] ?? '').toString().toLowerCase() ==
              selectedDepartment!.toLowerCase();

      return matchesSearch && matchesYear && matchesDepartment;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Applications",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 18),
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
        toolbarHeight: 56,
        elevation: 2,
      ),
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.03),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Filters row
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Year",
                      border: OutlineInputBorder(),
                    ),
                    value: selectedYear,
                    items: years.map((year) {
                      return DropdownMenuItem(
                        value: year,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(year),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => selectedYear = value);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 5,
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: "Department",
                      border: OutlineInputBorder(),
                    ),
                    value: selectedDepartment,
                    items: departments.map((dept) {
                      return DropdownMenuItem(
                        value: dept,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(dept),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => selectedDepartment = value);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        selectedYear = null;
                        selectedDepartment = null;
                        searchController.clear();
                      });
                    },
                    child: const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text("Reset", style: TextStyle(fontSize: 14)),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: screenHeight * 0.02),
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Search",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),

            SizedBox(height: screenHeight * 0.02),
            Expanded(
              child: isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.green),
                    )
                  : filteredApplications.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.assignment_outlined,
                            size: 64,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No applications found',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Apply for schemes to see them here',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.all(screenWidth * 0.04),
                      itemCount: filteredApplications.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return _buildOptimizedApplicationCard(
                          filteredApplications[index],
                          screenWidth,
                          screenHeight,
                          index,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptimizedApplicationCard(
    Map<String, dynamic> app,
    double screenWidth,
    double screenHeight,
    int index,
  ) {
    final submittedAt = app['submittedAt'] != null
        ? (app['submittedAt'] is DateTime
              ? app['submittedAt'] as DateTime
              : app['submittedAt'] is Timestamp
                  ? (app['submittedAt'] as Timestamp).toDate()
                  : DateTime.now())
        : null;

    final status = app['status'] ?? 'pending';

    return Card(
      margin: EdgeInsets.only(bottom: screenHeight * 0.02),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: _getStatusColor(status).withOpacity(0.3),
        ),
      ),
      color: Colors.white,
      elevation: 2,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ApplicationDetailPage(application: app),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with ID and Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'ID: ${app['id']?.toString().length != null && app['id']!.toString().length > 6 ? app['id'].toString().substring(0, 6) : app['id'] ?? 'N/A'}...',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(status),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      status.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Scheme name
              Text(
                app['schemeName'] ?? 'Unknown Scheme',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),

              // Department
              Text(
                'Department: ${app['department'] ?? 'N/A'}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 4),

              // Submitted date
              if (submittedAt != null)
                Row(
                  children: [
                    Icon(
                      Icons.schedule,
                      size: 14,
                      color: Colors.blue.shade600,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "Submitted: ${_formatDate(submittedAt)}",
                      style: TextStyle(
                        color: Colors.blue.shade600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
            ],
          ),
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
      case 'under_review':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }
}
