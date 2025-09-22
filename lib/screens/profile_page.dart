import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:khedut_sahayak/login_page.dart';
import 'farmer_login_screen.dart';
import 'help_support_screen.dart';
import 'language_screen.dart';
import 'my_applications_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    // ✅ Handle null user
    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text(
            "You are not logged in. Please log in to continue.",
            style: TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 🔹 Profile Header
          Container(
            color: Colors.green,
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 20),
            child: StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(user.uid)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  );
                }

                if (!snapshot.hasData || snapshot.data?.data() == null) {
                  return const Text(
                    "No user data found",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  );
                }

                final userData = snapshot.data!.data() as Map<String, dynamic>;

                final photoUrl = userData['photoURL'] as String?;
                final displayImage = (photoUrl != null && photoUrl.isNotEmpty)
                    ? NetworkImage(photoUrl)
                    : const AssetImage("assets/logo.png") as ImageProvider;

                return Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.white,
                      backgroundImage: displayImage,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "${userData['firstName'] ?? ''} ${userData['lastName'] ?? ''}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      userData['email'] ?? '',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // 🔹 Menu Items
          ListTile(
            leading: const Icon(Icons.description, color: Colors.green),
            title: const Text("My Applications"),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MyApplicationsScreen(),
                ),
              );
            },
          ),
          const Divider(height: 1),

          ListTile(
            leading: const Icon(
              Icons.admin_panel_settings,
              color: Colors.green,
            ),
            title: const Text("Farmer Login"),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FarmerLoginScreen(),
                ),
              );
            },
          ),
          const Divider(height: 1),

          ListTile(
            leading: const Icon(Icons.language, color: Colors.green),
            title: const Text("Language"),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LanguageScreen()),
              );
            },
          ),
          const Divider(height: 1),

          ListTile(
            leading: const Icon(Icons.help, color: Colors.green),
            title: const Text("Help & Support"),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HelpSupportScreen(),
                ),
              );
            },
          ),
          const Divider(height: 1),

          // 🔹 Logout
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.green),
            title: const Text("Logout"),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
            onTap: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              }
            },
          ),
          const Divider(height: 1),

          const SizedBox(height: 20),
          const Center(
            child: Text(
              "App Version 1.0.4",
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
