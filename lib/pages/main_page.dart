import 'package:flutter/material.dart';
import 'home_page.dart';
import 'doa_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;

  final pages = [
    const HomePage(),
    const DoaPage(),
    const Center(child: Text("Artikel")),
    const Center(child: Text("Dzikir")),
    const Center(child: Text("Profil")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        child: BottomNavigationBar(
          currentIndex: index,
          selectedItemColor: const Color(0xff0FA3B1),
          unselectedItemColor: Colors.grey,
          onTap: (i) => setState(() => index = i),
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.article), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
          ],
        ),
      ),
    );
  }
}