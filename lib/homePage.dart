import 'package:flutter/material.dart';
import 'package:lesson6_month2_b/appDrawer.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
    });

    @override
  State<HomePage> createState() => _HomePageState();
}

  class _HomePageState extends State<HomePage> {
    int _currentIndex = 0;

    final List<Widget> _pages = const [
      SizedBox(),

      Center(child: Text('Home')),
      Center(child: Text('Calls')),
      Center(child: Text('Contacts')),
    ];

    @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      title: Text('Telegram'),
    ),
    drawer: AppDrawer(
      onToggleTheme: widget.onToggleTheme,
      themeMode: widget.themeMode
    ),
    body: _currentIndex == 0 ? chatList() : _pages[_currentIndex],
    
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: _currentIndex, //Подсвечивает активную вкладку
      onTap: (index) {
        setState(() {
          _currentIndex = index; //Обновляет индекс при нажатии
        });
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Calls'),
        BottomNavigationBarItem(icon: Icon(Icons.contacts), label: 'Contacts'),
      ],
      ),
   );
  }
    Widget chatList() {
    return ListView.separated(
        itemCount: 1,
        itemBuilder: (context, index) {
          return Column(
            children: [
            ListTile(
            leading: CircleAvatar(
              child: Text('A'),
            ),
            title: Text('Amir', style: TextStyle(fontWeight: FontWeight.w600),),
            subtitle: Text('Yo! WhatsApp?'),
            trailing: Text('18:46', style: TextStyle(color: Colors.grey),),
          ),
          Divider( height: 1),

          ListTile(
            leading: CircleAvatar(
              child: Text('G'),
            ),
            title: Text('Granny', style: TextStyle(fontWeight: FontWeight.w600),),
            subtitle: Text('Buy some milk after school'),
            trailing: Text('13:00', style: TextStyle(color: Colors.grey),),
          ),
          Divider( height: 1),

          ListTile(
            leading: CircleAvatar(
              child: Text('M'),
            ),
            title: Text('Mentor', style: TextStyle(fontWeight: FontWeight.w600),),
            subtitle: Text('Need a help?'),
            trailing: Text('19:49', style: TextStyle(color: Colors.grey),),
          ),
          Divider( height: 1),

          ListTile(
            leading: CircleAvatar(
              child: Text('M'),
            ),
            title: Text('Mom', style: TextStyle(fontWeight: FontWeight.w600),),
            subtitle: Text('Where are you?'),
            trailing: Text('13:05', style: TextStyle(color: Colors.grey),),
          ),
          ],
          );
        }, 
        separatorBuilder: (context, index) {
          return Divider(
            height: 1,
          );
        },
       );
  }
  }