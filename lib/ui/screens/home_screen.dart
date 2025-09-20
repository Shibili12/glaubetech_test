import 'package:flutter/material.dart';
import 'package:glaubetech_test/core/utils/apptheme.dart';
import 'package:glaubetech_test/ui/screens/album_Screen.dart';
import 'package:glaubetech_test/ui/screens/country_screen.dart';
import 'package:glaubetech_test/ui/screens/greeting_Screen.dart';
import 'package:glaubetech_test/ui/screens/settings_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentindex = 0;
  var pages = [
    GreetingScreen(),
    AlbumScreen(),
    CountryScreen(),
    SettingsScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.shifting,
        selectedItemColor: Apptheme().appblue,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: GoogleFonts.poppins(),
        unselectedLabelStyle: GoogleFonts.poppins(),
        currentIndex: currentindex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.image), label: "Album"),
          BottomNavigationBarItem(
              icon: Icon(Icons.holiday_village), label: "Country"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: "Settings"),
        ],
        onTap: (value) {
          setState(() {
            currentindex = value;
          });
        },
      ),
      body: pages[currentindex],
    );
  }
}
