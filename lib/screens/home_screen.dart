import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen> {
  @override
  Widget build(BuildContext contect) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      drawer: Drawer(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.person, size: 30),
                      title: Text(
                        "Profile",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    // HomePage
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.home_sharp, size: 30),
                      title: Text(
                        "Home",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),

                    // My Application
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.settings_applications, size: 30),
                      title: Text(
                        "My Application",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    // Notifications
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.notification_important, size: 30),
                      title: Text(
                        "Notifications",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),

                    // Settings
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.settings, size: 30),
                      title: Text(
                        "Settings",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                // Log Out
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  trailing: Icon(Icons.exit_to_app_outlined, size: 30),
                  title: Text(
                    "Log Out",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
