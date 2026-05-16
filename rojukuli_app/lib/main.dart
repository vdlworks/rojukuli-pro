import 'package:flutter/material.dart';

void main() {
  runApp(const RojukuliProApp());
}

class RojukuliProApp extends StatelessWidget {
  const RojukuliProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rojukuli Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: const JobListScreen(),
    );
  }
}

class JobListScreen extends StatelessWidget {
  const JobListScreen({super.key});

  final List<Map<String, String>> jobs = const [
    {
      'title': 'Mistri Pani - Building Work',
      'pay': '₹800 / day',
      'location': 'Guntur',
      'time': '8 AM - 6 PM'
    },
    {
      'title': 'Painting Pani',
      'pay': '₹700 / day',
      'location': 'Vijayawada',
      'time': '9 AM - 5 PM'
    },
    {
      'title': 'Loading / Unloading',
      'pay': '₹600 / day',
      'location': 'Tenali',
      'time': '7 AM - 4 PM'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rojukuli Pro'),
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: jobs.length,
        itemBuilder: (context, index) {
          final job = jobs[index];
          return JobCard(
            title: job['title']!,
            pay: job['pay']!,
            location: job['location']!,
            time: job['time']!,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Post Job feature soon...')),
          );
        },
        backgroundColor: Colors.orange.shade700,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  final String title;
  final String pay;
  final String location;
  final String time;

  const JobCard({
    super.key,
    required this.title,
    required this.pay,
    required this.location,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.currency_rupee, size: 18, color: Colors.green),
                Text(pay, style: const TextStyle(fontSize: 16, color: Colors.green)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on, size: 18, color: Colors.grey),
                Text(location),
                const SizedBox(width: 16),
                const Icon(Icons.access_time, size: 18, color: Colors.grey),
                Text(time),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Applied for $title')),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text('Apply Now', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}