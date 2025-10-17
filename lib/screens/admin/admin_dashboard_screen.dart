import 'package:cet132quiz/screens/admin/statistics_screen.dart';
import 'package:cet132quiz/screens/user/quiz_list_screen.dart';
import 'package:cet132quiz/widgets/app_bar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  // Helper function to create dashboard cards
  Widget _buildInfoCard(String title, Stream<QuerySnapshot> stream) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            StreamBuilder<QuerySnapshot>(
              stream: stream,
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const CircularProgressIndicator();
                return Text(
                  snapshot.data!.docs.length.toString(),
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Helper function to create menu items
  Widget _buildMenuItem(
      BuildContext context, String title, String subtitle, VoidCallback onTap) {
    return Card(
      elevation: 2,
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CetAppBar(title: 'Admin Dashboard'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Info Cards Section
            Row(
              children: [
                Expanded(
                    child: _buildInfoCard(
                        'Users', FirebaseFirestore.instance.collection('users').snapshots())),
                const SizedBox(width: 16),
                Expanded(
                    child: _buildInfoCard('Quizzes',
                        FirebaseFirestore.instance.collection('quizzes').snapshots())),
              ],
            ),
            const SizedBox(height: 30),

            // Menu Section
            _buildMenuItem(
              context,
              'Manage Quizzes',
              'Create, edit, delete',
              () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const QuizListScreen(isAdmin: true)),
              ),
            ),
            const SizedBox(height: 10),
            _buildMenuItem(
              context,
              'View Statistics',
              'Scores and performance',
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const StatisticsScreen()),
              ),
            ),
            const Spacer(),
            // Logout Button
            ElevatedButton.icon(
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              onPressed: () => FirebaseAuth.instance.signOut(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}