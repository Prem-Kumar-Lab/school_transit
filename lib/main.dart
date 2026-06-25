import 'package:flutter/material.dart';
import 'screens/admin_login_screen.dart';
import 'screens/driver_login_screen.dart';

void main() {
  runApp(const SchoolTransitApp());
}

class SchoolTransitApp extends StatelessWidget {
  const SchoolTransitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'School Transit',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'School Transit',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: 220,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AdminLoginScreen(),
                      ),
                    );
                  },
                  child: const Text('Admin Login'),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: 220,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DriverLoginScreen(),
                      ),
                    );
                  },
                  child: const Text('Driver Login'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}