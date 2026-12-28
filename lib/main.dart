import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'farm_screen.dart';
import 'reports_screen.dart';
import 'profile_screen.dart';

void main() => runApp(const AgriSenseApp());

class AgriSenseApp extends StatelessWidget {
  const AgriSenseApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AgriSense',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B5E20)),
        scaffoldBackgroundColor: const Color(0xFFF3F6F4),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});
  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  String _farmerName = 'Debanjan (Farmer)';
  String _location = 'Haldia, West Bengal';
  String _landArea = '4.5 Acres';
  String _crops = 'Paddy, Potato, Vegetables';
  bool _droneMotorIssue = false;

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        farmerName: _farmerName,
        location: _location.split(',').first,
        droneMotorIssue: _droneMotorIssue,
        onNavigateTab: (i) => setState(() => _selectedIndex = i),
        onToggleDroneIssue: (v) => setState(() => _droneMotorIssue = v),
      ),
      const FarmScreen(),
      const ReportsAIScreen(),
      ProfileScreen(
        name: _farmerName,
        location: _location,
        landArea: _landArea,
        crops: _crops,
        onSave: (n, l, a, c) => setState(() {
          _farmerName = n;
          _location = l;
          _landArea = a;
          _crops = c;
        }),
      ),
    ];
    return Scaffold(
      body: SafeArea(child: screens[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1B5E20),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.eco_rounded), label: 'Farm'),
          BottomNavigationBarItem(icon: Icon(Icons.article_rounded), label: 'Reports'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}
