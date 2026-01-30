import 'package:flutter/material.dart';
import 'package:lesson6_month2_b/callPage.dart';
import 'package:lesson6_month2_b/contactPage.dart';
import 'package:lesson6_month2_b/settingsPage.dart';

class AppDrawer extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode; 

  const AppDrawer({super.key, required this.onToggleTheme, required this.themeMode});

  @override
  Widget build(BuildContext context) {
    final telegramBlue = const Color(0xFF2AABEE);
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          SwitchListTile(
            title: const Text('Dark theme'),
            value: themeMode == ThemeMode.dark, 
            onChanged: (_) {
              onToggleTheme();
              Navigator.pop(context);
            },
            ),
          Container(
            height: 170,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: telegramBlue,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: const[
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 34, color: Color(0xFF2AABEE),),
                ),
                SizedBox(height: 12),
                Text('Esenbekova Aziza',
                style: TextStyle(color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold),
                ),
                Text('+996 505 880 888',
                style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          DrawerItem (
            context, 
            icon: Icons.chat, 
            title: 'Chats', 
            onTap: () => Navigator.pop(context),
          ),
          DrawerItem(
            context, 
            icon: Icons.call, 
            title: 'Calls', 
            onTap: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) => const CallPage()),
                );
            },
            ),
             DrawerItem(
              context, 
              icon: Icons.contacts, 
              title: 'Contacts', 
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ContactPage()),
                  );
              },
              ),
            const Divider(),
            DrawerItem(
              context, 
              icon: Icons.settings, 
              title: 'Settings', 
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsPage()),
                  );
              },
              ),
              DrawerItem(
                context, 
                icon: Icons.help_outline, 
                title: 'Help', 
                onTap: () {},
                ),
               
        ],
      ),
    );
  }

  Widget DrawerItem(
  BuildContext context,{
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(title),
      onTap: onTap,
      horizontalTitleGap: 8,
    );
  }
}

