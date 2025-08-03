import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String? loggedInEmail;

  @override
  void initState() {
    super.initState();
    final sessionBox = Hive.box<String>('sessionBox');
    loggedInEmail = sessionBox.get('loggedInUser');
  }

  Future<void> logout() async {
    final sessionBox = Hive.box<String>('sessionBox');
    await sessionBox.delete('loggedInUser');

    // Navigate to login screen and clear navigation stack
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              var box = Hive.box('userBox');
              box.delete('email');
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome, $loggedInEmail',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/sell');
              },
              child: Text('Sell Product'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/buy');
              },
              child: Text('Buy Product'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/myads');
              },
              child: Text('My Ads'),
            ),
          ],
        ),
      ),
    );
  }
}
