import 'package:flutter/material.dart';
import 'profile_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Demo',
      theme: ThemeData(primarySwatch: Colors.cyan),
      home: const ProfileScreen2(),
      debugShowCheckedModeBanner: false,
    );
  }
}
