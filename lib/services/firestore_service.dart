class FirestoreService {
  // Mock data service without Firebase
  
  // Get current user ID
  static String? get currentUserId => 'mock_user_123';

  // =======================
  // DASHBOARD STATS
  // =======================
  static Future<Map<String, int>> getDashboardStats() async {
    // Mock data
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'availableSchemes': 5,
      'myApplications': 3,
      'pendingApplications': 1,
      'approvedApplications': 2,
    };
  }

  // =======================
  // SCHEMES
  // =======================
  static Future<List<Map<String, dynamic>>> getSchemes() async {
    // Mock data
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': 'scheme_001',
        'title': 'PM-KISAN Samman Nidhi',
        'description': 'Financial assistance to farmers for income support',
        'department': 'Agriculture',
        'amount': 6000,
        'eligibility': 'All farmer families',
        'deadline': DateTime.now().add(const Duration(days: 30)),
      },
      {
        'id': 'scheme_002', 
        'title': 'Dairy Development Scheme',
        'description': 'Support for dairy farming and milk production',
        'department': 'Animal Husbandry',
        'amount': 50000,
        'eligibility': 'Dairy farmers with minimum 2 animals',
        'deadline': DateTime.now().add(const Duration(days: 45)),
      },
      {
        'id': 'scheme_003',
        'title': 'Organic Farming Subsidy',
        'description': 'Subsidy for organic farming practices',
        'department': 'Agriculture',
        'amount': 25000,
        'eligibility': 'Farmers adopting organic methods',
        'deadline': DateTime.now().add(const Duration(days: 60)),
      },
      {
        'id': 'scheme_004',
        'title': 'Fisheries Development Grant',
        'description': 'Grant for fish farming and aquaculture',
        'department': 'Fisheries',
        'amount': 75000,
        'eligibility': 'Fish farmers and cooperative societies',
        'deadline': DateTime.now().add(const Duration(days: 20)),
      },
      {
        'id': 'scheme_005',
        'title': 'Horticulture Promotion Scheme',
        'description': 'Support for fruit and vegetable cultivation',
        'department': 'Horticulture',
        'amount': 40000,
        'eligibility': 'Farmers with minimum 1 acre land',
        'deadline': DateTime.now().add(const Duration(days: 35)),
      },
    ];
  }

  static Future<void> addScheme(Map<String, dynamic> schemeData) async {
    // Mock implementation - just simulate success
    await Future.delayed(const Duration(milliseconds: 300));
    schemeData['createdAt'] = DateTime.now();
    schemeData['createdBy'] = currentUserId;
    // In real implementation, this would save to Firestore
    print('Scheme added: ${schemeData['title']}');
  }

  static Future<Map<String, dynamic>?> getSchemeById(String schemeId) async {
    // Mock implementation - return scheme data based on ID
    await Future.delayed(const Duration(milliseconds: 300));
    
    final schemes = await getSchemes();
    try {
      return schemes.firstWhere((scheme) => scheme['id'] == schemeId);
    } catch (e) {
      return null;
    }
  }

  // =======================
  // APPLICATIONS
  // =======================
  static Future<void> submitApplication(
    Map<String, dynamic> applicationData,
  ) async {
    // Mock implementation - simulate application submission
    await Future.delayed(const Duration(milliseconds: 500));
    applicationData['userId'] = currentUserId;
    applicationData['status'] = 'pending';
    applicationData['submittedAt'] = DateTime.now();
    applicationData['id'] = 'app_${DateTime.now().millisecondsSinceEpoch}';
    // In real implementation, this would save to Firestore
    print('Application submitted: ${applicationData['schemeTitle']}');
  }

  /// Get all user applications
  static Future<List<Map<String, dynamic>>> getUserApplications() async {
    // Mock data
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': 'app001',
        'schemeTitle': 'PM-KISAN Samman Nidhi',
        'department': 'Agriculture',
        'applicantName': 'Vaibhav Makwana',
        'status': 'approved',
        'submittedAt': DateTime.now().subtract(const Duration(days: 15)),
        'amount': 6000,
      },
      {
        'id': 'app002',
        'schemeTitle': 'Dairy Development Scheme',
        'department': 'Animal Husbandry',
        'applicantName': 'Vaibhav Makwana',
        'status': 'under_review',
        'submittedAt': DateTime.now().subtract(const Duration(days: 7)),
        'amount': 50000,
      },
      {
        'id': 'app003',
        'schemeTitle': 'Organic Farming Subsidy',
        'department': 'Agriculture',
        'applicantName': 'Vaibhav Makwana',
        'status': 'pending',
        'submittedAt': DateTime.now().subtract(const Duration(days: 3)),
        'amount': 25000,
      },
    ];
  }

  // =======================
  // RECENT UPDATES & TRACKING
  // =======================
  static Future<List<Map<String, dynamic>>> getRecentUpdates() async {
    // Mock data
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      {
        'id': '1',
        'title': 'New schemes available for Agriculture department',
        'description': 'PM-KISAN and other schemes are now open for applications',
        'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
        'type': 'scheme',
      },
      {
        'id': '2', 
        'title': 'Application deadline approaching for PM-KISAN',
        'description': 'Submit your applications before the deadline',
        'timestamp': DateTime.now().subtract(const Duration(days: 1)),
        'type': 'deadline',
      },
      {
        'id': '3',
        'title': 'Your application for Dairy Scheme is under review',
        'description': 'Application ID: DS2024001 is being processed',
        'timestamp': DateTime.now().subtract(const Duration(days: 3)),
        'type': 'application',
      },
    ];
  }

  static Future<void> addRecentUpdate({
    required String title,
    required String message,
    required String type,
    String? userId,
  }) async {
    // Mock implementation - simulate adding update
    await Future.delayed(const Duration(milliseconds: 200));
    final update = {
      'title': title,
      'message': message,
      'type': type,
      'userId': userId ?? currentUserId,
      'timestamp': DateTime.now(),
      'isRead': false,
    };
    // In real implementation, this would save to Firestore
    print('Recent update added: $title');
  }

  static Future<Map<String, dynamic>?> getApplicationById(String applicationId) async {
    // Mock implementation - return application data based on ID
    await Future.delayed(const Duration(milliseconds: 300));
    
    final applications = await getUserApplications();
    try {
      return applications.firstWhere((app) => app['id'] == applicationId);
    } catch (e) {
      return null;
    }
  }

  static Future<void> updateApplicationStatus(String applicationId, String status, {String? remarks}) async {
    // Mock implementation - simulate status update
    await Future.delayed(const Duration(milliseconds: 300));
    
    final application = await getApplicationById(applicationId);
    if (application != null) {
      await addRecentUpdate(
        title: 'Application Status Updated',
        message: 'Your application for ${application['schemeTitle']} is now $status',
        type: 'application',
        userId: application['userId'],
      );
    }
    print('Application $applicationId status updated to: $status');
  }

  static Future<List<Map<String, dynamic>>> getApplicationHistory(String applicationId) async {
    // Mock implementation - return sample history
    await Future.delayed(const Duration(milliseconds: 300));
    
    return [
      {
        'id': 'hist_001',
        'action': 'Application Submitted',
        'status': 'pending',
        'remarks': 'Application received and under initial review',
        'timestamp': DateTime.now().subtract(const Duration(days: 7)),
        'updatedBy': 'system',
      },
      {
        'id': 'hist_002',
        'action': 'Document Verification',
        'status': 'under_review',
        'remarks': 'Documents verified successfully',
        'timestamp': DateTime.now().subtract(const Duration(days: 5)),
        'updatedBy': 'officer_123',
      },
      {
        'id': 'hist_003',
        'action': 'Field Verification',
        'status': 'under_review',
        'remarks': 'Field inspection completed',
        'timestamp': DateTime.now().subtract(const Duration(days: 2)),
        'updatedBy': 'field_officer_456',
      },
    ];
  }

  static Future<void> addApplicationHistory(String applicationId, {
    required String action,
    required String status,
    String? remarks,
  }) async {
    // Mock implementation - simulate adding history
    await Future.delayed(const Duration(milliseconds: 200));
    print('Application history added: $action for $applicationId');
  }

  // =======================
  // SAMPLE DATA (INIT)
  // =======================
  static Future<void> initializeSampleData() async {
    // Mock implementation - data is already available through other methods
    await Future.delayed(const Duration(milliseconds: 100));
    print('Sample data initialized (mock)');
  }
}
