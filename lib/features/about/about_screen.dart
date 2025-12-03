import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'SkyCast Weather App\n'
          '- Built with Flutter\n'
          '- Uses Riverpod State Management\n'
          '- Powered by OpenWeather API\n'
          '- Includes Forecast Chart\n'
          '- Supports Favourites CRUD\n',
        ),
      ),
    );
  }
}
