import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:userapp/providers/client_provider.dart';
//import 'package:hive/hive.dart';

// Screens
import 'package:userapp/screens/login_screen.dart';
import 'package:userapp/screens/reset_password_screen.dart';
import 'package:userapp/screens/signup_screen.dart';
import 'package:userapp/screens/tutorial-pages/welcoming_screen.dart';
import 'package:userapp/screens/home_screen.dart';

// Services
import 'package:userapp/services/auth_service.dart';
import 'package:userapp/services/client_api.dart';

// Themes
import 'package:userapp/themes/custom_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final loggedIn = await AuthService.isLoggedIn();
  final clientID = await AuthService.getClientID();
  await Hive.initFlutter();
  await Hive.openBox('cacheBox');

  final containerProvider = ProviderContainer();

  if (loggedIn && clientID != null) {
    await loadData(containerProvider, clientID);
  }

  runApp(
    UncontrolledProviderScope(
      container: containerProvider,
      child: MyApp(startHome: loggedIn),
    ),
  );
}

Future<void> loadData(ProviderContainer container, String clientID) async {
  final clientApi = ClientAPI();

  Map<String, dynamic> clientInfo = await clientApi.getClient(
    int.parse(clientID!),
  );
  final customClientProvider = clientProvider.notifier;

  container
      .read(customClientProvider)
      .loadClientInfo(
        clientInfo["ID"],
        clientInfo["FirstName"],
        clientInfo["LastName"],
        clientInfo["DateCreated"],
        clientInfo["NationalNo"],
        clientInfo["NationalCoountryID"],
        clientInfo["DateOfBirth"],
        clientInfo["Gendor"],
        clientInfo["Address"],
        clientInfo["Phone"],
        clientInfo["Email"],
      );
}

class MyApp extends StatelessWidget {
  final startHome;
  MyApp({super.key, required this.startHome});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: CustomTheme.dark,
      home: startHome
          ? HomeScreen()
          : LoginScreen(), // startHome ? HomeScreen() : LoginScreen(),
      routes: {
        "LoginScreen": (context) => LoginScreen(),
        "SignupScreen": (context) => SignupScreen(),
        "ResetPasswordScreen": (context) => ResetPasswordScreen(),
        "WelcomingScreen": (sfcontext) => WelcomingScreen(),
        "HomeScreen": (context) => HomeScreen(),
      },
    );
  }
}
