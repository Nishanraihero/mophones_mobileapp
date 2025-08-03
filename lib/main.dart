import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'screens/login_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/dashboard_screen.dart';

// Optional placeholder screens
class SellScreen extends StatelessWidget {
  const SellScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sell Product")),
      body: const Center(child: Text("Sell your iPhone here")),
    );
  }
}

class BuyScreen extends StatelessWidget {
  const BuyScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Buy Product")),
      body: const Center(child: Text("Browse iPhones to buy")),
    );
  }
}

class MyAdsScreen extends StatelessWidget {
  const MyAdsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Ads")),
      body: const Center(child: Text("Your listed iPhones")),
    );
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mophones',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/dashboard': (context) => DashboardScreen(),
        '/sell': (context) => SellScreen(),
        '/buy': (context) => BuyScreen(),
        '/myads': (context) => MyAdsScreen(),
      },
    );
  }
}
