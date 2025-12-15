import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Screens
import 'package:userapp/screens/login_screen.dart';
import 'package:userapp/screens/reset_password_screen.dart';
import 'package:userapp/screens/signup_screen.dart';
import 'package:userapp/screens/tutorial-pages/welcoming_screen.dart';
import 'package:userapp/screens/home_screen.dart';

// Themes
import 'package:userapp/themes/custom_theme.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: CustomTheme.dark,
      home: LoginScreen(),
      routes: {
        "LoginScreen": (context) => LoginScreen(),
        "SignupScreen": (context) => SignupScreen(),
        "ResetPasswordScreen": (context) => ResetPasswordScreen(),
        "WelcomingScreen": (context) => WelcomingScreen(),
        "HomeScreen": (context) => HomeScreen(),
      },
    );
  }
}
