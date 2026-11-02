import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:userapp/screens/drawer_screens/myapplication_screen.dart';
import 'package:userapp/screens/drawer_screens/mylicenses_screen.dart';
import 'package:userapp/screens/drawer_screens/profile_screen.dart';
import 'package:userapp/screens/drawer_screens/notification_screen.dart';
import 'package:userapp/screens/drawer_screens/settings_screen.dart';
import 'package:userapp/screens/drawer_screens/tests.dart';
import 'package:userapp/services/auth_service.dart';

class CustomDrawer extends StatelessWidget {
  CustomDrawer({super.key});

  var box = Hive.box('cacheBox');

  @override
  Widget build(BuildContext context) {
    return Drawer(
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
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => ProfileScreen(),
                        ),
                      );
                    },
                    child: ListTile(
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

                  /// ----- My Licesnse Screen ------
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => MyLicensesScreen(),
                        ),
                      );
                    },
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.contact_mail_rounded, size: 30),
                      title: Text(
                        "My Licenses",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),

                  // My Application
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => MyApplicationScreen(),
                        ),
                      );
                    },
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.text_snippet_rounded, size: 30),
                      title: Text(
                        "My Application",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),

                  // My Tests
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => TestsScreen()),
                      );
                    },
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.text_increase_sharp, size: 30),
                      title: Text(
                        "My Tests",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                  // Notifications
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => NotificationScreen(),
                        ),
                      );
                    },
                    child: ListTile(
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
                  ),

                  // Settings
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => SettingsScreen(),
                        ),
                      );
                    },
                    child: ListTile(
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
                  ),
                ],
              ),
              // Log Out
              GestureDetector(
                onTap: () async {
                  await AuthService.logout();

                  box.deleteAll([
                    'drivinglicenses',
                    'testappointments',
                    'client',
                  ]);
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil("LoginScreen", (route) => false);
                },
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  trailing: Icon(Icons.exit_to_app_outlined, size: 30),
                  title: Text(
                    "Log Out",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
