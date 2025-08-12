import 'package:assignment12/screens/EmployeeProfilePage.dart';
import 'package:assignment12/screens/EmployeesPage.dart';
import 'package:assignment12/screens/LocationPage.dart';
import 'package:assignment12/screens/LoginPage.dart';
import 'package:assignment12/screens/RegistrationPage.dart';
import 'package:assignment12/screens/SettingPage.dart';
import 'package:assignment12/screens/SplashScreen.dart';
import 'package:assignment12/screens/WeatherPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
        routes: {
         'SplashScreen' : (BuildContext ctx) => SplashScreen(title: "SplashScreen"),
          '/Login': (context) => LoginPage(title: 'Login'),
          '/register': (context) => RegistrationPage(title: 'Register'),
          '/employees': (context) => EmployeesPage(title: 'Employees'),
          '/weather': (context) => WeatherPage(title: 'Weather',),
          '/settings': (context) => SettingPage(title: 'Settings'),
        },

        home: SplashScreen(title: 'Splash Screen'),
    );
  }
}

