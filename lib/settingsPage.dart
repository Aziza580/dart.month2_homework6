import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      title: Text('Settings'),
    ),
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('About phone', style: TextStyle(color: const Color.fromARGB(255, 52, 52, 52), fontWeight: FontWeight.w600, fontSize: 20),
        ),
        Divider(height: 1),
        Text('Screen lock', style: TextStyle(color: Color.fromARGB(255, 52, 52, 52), fontWeight: FontWeight.w600, fontSize: 20),
        ),
        Divider(height: 1),
        Text('Personalization', style: TextStyle(color: Color.fromARGB(255, 52, 52, 52), fontWeight: FontWeight.w600, fontSize: 20),
        ),
      ],
    ),
   );
  }

  
}