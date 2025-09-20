import 'package:flutter/material.dart';
import 'package:glaubetech_test/core/network/api_service.dart';
import 'package:glaubetech_test/providers/album_provider.dart';
import 'package:glaubetech_test/providers/country_provider.dart';
import 'package:glaubetech_test/ui/screens/splash_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AlbumProvider(api: ApiService())),
        ChangeNotifierProvider(
            create: (_) => CountryProvider(api: ApiService())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          useMaterial3: false,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
