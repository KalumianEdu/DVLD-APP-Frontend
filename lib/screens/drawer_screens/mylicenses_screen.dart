import 'package:flutter/material.dart';

class MyLicensesScreen extends StatefulWidget {
  @override
  State<MyLicensesScreen> createState() => _MyLicensesScreen();
}

class _MyLicensesScreen extends State<MyLicensesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("My Licenses")));
  }
}
