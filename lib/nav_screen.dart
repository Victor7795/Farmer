import 'package:khedut_sahayak/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'login_page.dart';
import 'dash_Screen.dart';
import 'screens/scheme_page.dart';
import 'screens/application_page.dart';

class NavbarScreen extends StatefulWidget {
  const NavbarScreen({super.key});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardPage(),
      const SchemePage(),
      const ApplicationPage(),
      const ProfileScreen(),
    ];

    return Scaffold(
      // appBar: AppBar(
      //   title: Text(_getTitle(_currentIndex)),
      //   backgroundColor: Colors.green,
      //   actions: [
      //     IconButton(
      //       icon: const Icon(Icons.logout),
      //       onPressed: () {
      //         Navigator.pushReplacement(
      //           context,
      //           MaterialPageRoute(builder: (_) => const LoginPage()),
      //         );
      //       },
      //     ),
      //   ],
      // ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: "Scheme",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: "Application",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return "";
      case 1:
        return "";
      case 2:
        return "";
      case 3:
        return "";
      default:
        return "Farmer App";
    }
  }
}
