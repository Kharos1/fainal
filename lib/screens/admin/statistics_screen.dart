import 'package:cet132quiz/widgets/app_bar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Add 'intl' package to pubspec.yaml

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CetAppBar(title: 'Statistics'),
      body: StreamBuilder<QuerySnapshot>(
        // Order by timestamp to show the most recent first
        stream: FirebaseFirestore.instance.collection('results').orderBy('timestamp', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No results found.'));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var result = snapshot.data!.docs[index];
              var data = result.data() as Map<String, dynamic>;

              // Format timestamp for display
              String formattedDate = 'Date not available';
              if (data['timestamp'] != null) {
                Timestamp ts = data['timestamp'];
                formattedDate = DateFormat('yyyy-MM-dd – kk:mm').format(ts.toDate());
              }

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text('${data['score']}/${data['totalQuestions']}'),
                  ),
                  title: Text(data['quizTitle'] ?? 'Unknown Quiz'),
                  subtitle: Text('${data['userEmail'] ?? 'Unknown User'}\n$formattedDate'),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}