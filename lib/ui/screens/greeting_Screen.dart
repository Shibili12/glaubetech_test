import 'package:flutter/material.dart';
import 'package:glaubetech_test/core/utils/apptheme.dart';
import 'package:google_fonts/google_fonts.dart';

class GreetingScreen extends StatefulWidget {
  const GreetingScreen({super.key});

  @override
  State<GreetingScreen> createState() => _GreetingScreenState();
}

class _GreetingScreenState extends State<GreetingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              getGreetings(),
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Apptheme().appblue),
            ),
            Text(
              "Explore Our World",
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: Colors.black),
            )
          ],
        ),
      ),
    );
  }

  String getGreetings() {
    String greetings = "";
    if (DateTime.now().hour > 5 && DateTime.now().hour < 12) {
      setState(() {
        greetings = "Hi , Good Morning.. ";
      });
    } else if (DateTime.now().hour >= 12 && DateTime.now().hour < 16) {
      setState(() {
        greetings = "Hi , Good Afternoon.. ";
      });
    } else if (DateTime.now().hour >= 16 && DateTime.now().hour < 19) {
      setState(() {
        greetings = "Hi , Good Evening.. ";
      });
    } else {
      setState(() {
        greetings = "Hi , Good Night.. ";
      });
    }
    return greetings;
  }
}
