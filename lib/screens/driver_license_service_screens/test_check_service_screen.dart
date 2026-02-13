import 'package:flutter/material.dart';
import 'package:userapp/screens/driver_license_service_screens/test.dart';

class TestCheckServiceScreen extends StatefulWidget {
  TestCheckServiceScreen({super.key});

  @override
  State<TestCheckServiceScreen> createState() => _TestCheckServiceScreenState();
}

class _TestCheckServiceScreenState extends State<TestCheckServiceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tests Check Service')),
      body: Center(child: Column(children: [])),
    );
  }
}
