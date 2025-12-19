
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'bottom_nav_bar.dart';

class AppLoader extends StatefulWidget {
  const AppLoader({super.key});

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader> {
  @override
  void initState() {
    super.initState();
    // Give time for bindings to initialize
    Future.delayed(Duration.zero, () {
      Get.offAll(() => BottomNavBar());
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}