import 'package:flutter/material.dart';
import 'package:helper_project/pages/ai_chef_page.dart';
import 'package:helper_project/pages/home_page.dart';

class MenuPage extends StatefulWidget {
  const new({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    AiChefPage(),
    Center(child: Text("Профиль", style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF186049),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Color(0xFFECE8AF)),
              highlightColor: const Color(0xFFD98327).withValues(alpha: 0.3),
              splashColor: const Color(0xFFD98327),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      body: _pages[_currentIndex],
      backgroundColor: Color.fromARGB(255, 236, 232, 175),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          children: [
            Container(
              height: 110,
              padding: const EdgeInsets.only(left: 16, bottom: 16),
              alignment: Alignment.bottomLeft,
              decoration: BoxDecoration(
                color: const Color.fromARGB(123, 123, 413, 312),
              ),
            ),
            ListTile(
              title: Text('Главная', style: TextStyle(fontSize: 18)),
              onTap: () {
                setState(() {
                  _currentIndex = 0;
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              title: Text('ИИ-шеф', style: TextStyle(fontSize: 18)),
              onTap: () {
                setState(() {
                  _currentIndex = 1;
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              title: Text('Профиль', style: TextStyle(fontSize: 18)),
              onTap: () {
                setState(() {
                  _currentIndex = 2;
                  Navigator.pop(context);
                });
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF186049),
        selectedItemColor: const Color(0xFFD98327),
        unselectedItemColor: const Color(0xFFECE8AF),
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Главная"),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: "ИИ-шеф",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Профиль"),
        ],
      ),
    );
  }
}
