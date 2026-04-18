import 'package:flutter/material.dart';
import '../widgets/menu_item.dart';
import 'doa_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              const Text(
                "Muslimku",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              /// Banner (modern gradient)
              Container(
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xff0FA3B1), Color(0xff3DDAD7)],
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Assalamu'alaikum",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Ibadahku",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 15),

              /// Grid
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  MenuItem(title: "Doa", icon: Icons.menu_book, page: const DoaPage()),
                  MenuItem(title: "Artikel", icon: Icons.article),
                  MenuItem(title: "Dzikir", icon: Icons.favorite),
                  MenuItem(title: "Nasehat", icon: Icons.lightbulb),
                  MenuItem(title: "Checklist", icon: Icons.check_box),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}