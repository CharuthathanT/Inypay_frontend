import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'presentation/screen/splash/splash_screen.dart'; // Import your splash

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp( // Changed to GetMaterialApp for GetX features
      debugShowCheckedModeBanner: false,
      title: 'InPay App',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreen(), // Set Splash as the starting point
    );
  }
}