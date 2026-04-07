import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Add this import
import 'package:untitled/View/Dashboard.dart';
import 'package:untitled/View/MainScreen.dart';
import 'package:untitled/View/Signin.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Wrap with ScreenUtilInit
    return ScreenUtilInit(
      // 2. Set the design size (Standard Desktop 1080p is 1920x1080)
      designSize: const Size(1920, 1080),
      minTextAdapt: true,
      splitScreenMode: true, // This initializes the field that caused your error
      builder: (context , child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Gujjar Store',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF6B5BFB),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          home: child, // Uses the child provided by the builder (Signin)
        );
      },
      child:  Mainscreen(),
    );
  }
}