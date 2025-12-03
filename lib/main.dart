import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/weather/home_screen.dart';
import 'features/favourites/favourites_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/about/about_screen.dart';

void main() {
  runApp(const ProviderScope(child: SkyCastApp()));
}

class SkyCastApp extends StatefulWidget {
  const SkyCastApp({super.key});

  @override
  State<SkyCastApp> createState() => _SkyCastAppState();
}

class _SkyCastAppState extends State<SkyCastApp> {
  int index = 0;

  final pages = const [
    HomeScreen(),
    FavouritesScreen(),
    SettingsScreen(),
    AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkyCast',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: Scaffold(
        body: pages[index],
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (i) => setState(() => index = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(
                icon: Icon(Icons.favorite), label: 'Favourites'),
            NavigationDestination(
                icon: Icon(Icons.settings), label: 'Settings'),
            NavigationDestination(icon: Icon(Icons.info), label: 'About'),
          ],
        ),
      ),
    );
  }
}
