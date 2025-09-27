import 'dart:async';
import 'package:flutter/material.dart';
import 'package:food_order/config.dart';

class FoodLoaderScreen extends StatefulWidget {
  const FoodLoaderScreen({super.key});

  @override
  State<FoodLoaderScreen> createState() => _FoodLoaderScreenState();
}

class _FoodLoaderScreenState extends State<FoodLoaderScreen> {
  @override
  void initState() {
    super.initState();
    // 3 saniye sonra splash ekranına geç
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, routeName.foodOrderSplashScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          "assets/images/appkartmain/gif/foodFinal2.gif",
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
