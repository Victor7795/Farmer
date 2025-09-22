import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:khedut_sahayak/services/auth_service.dart';
import 'package:khedut_sahayak/main_navigation.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock authentication - always show main navigation
    return const MainNavigation();
  }
}
