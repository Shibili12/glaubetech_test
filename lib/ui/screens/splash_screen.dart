import 'package:flutter/material.dart';
import 'package:glaubetech_test/core/utils/apptheme.dart';
import 'package:glaubetech_test/ui/screens/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 4), () {
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => LoginScreen()));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Apptheme().appblue,
      body: const Center(
        child: Icon(
          Icons.local_shipping_outlined,
          size: 50,
          color: Colors.white,
        ),
      ),
    );
  }
}
