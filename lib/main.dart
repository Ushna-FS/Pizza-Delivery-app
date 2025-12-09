import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart'; // <-- Import here
import 'package:pizza_store/routes/App_Pages.dart';
import 'package:pizza_store/routes/AppRoutes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize media_kit before using any Player
  MediaKit.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Pizza Store',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
    );
  }
}
