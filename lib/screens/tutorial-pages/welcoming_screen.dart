import 'package:flutter/material.dart';

class WelcomingScreen extends StatefulWidget {
  WelcomingScreen({super.key});

  @override
  State<WelcomingScreen> createState() => _WelcomingScreenState();
}

class _WelcomingScreenState extends State<WelcomingScreen> {
  final pageController = PageController();

  final List<Widget> _pages = [
    Center(
      child: Text(
        'Welcome to Driving License App',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        'Swipe to learn more about the features!',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    ),
    Center(
      child: Text(
        'Get Started Now!',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(controller: pageController, children: _pages),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            // You can navigate to the main part of your app here.
            print('Get Started button pressed');
            Navigator.of(context).pushReplacementNamed("HomeScreen");
          },
          child: Text('Get Started'),
        ),
      ),
    );
  }
}
