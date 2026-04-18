import 'package:flutter/material.dart';
import 'doa_detail_page.dart';

class DoaPage extends StatelessWidget {
  const DoaPage({super.key});

  final List<Map<String, String>> doaList = const [
    {
      "title": "Doa Bepergian",
      "arab": "سُبْحَانَ الَّذِي سَخَّرَ لَنَا...",
      "latin": "Subhanalladzi sakhkhoro lana...",
      "arti": "Maha suci Allah yang telah menundukkan..."
    },
    {
      "title": "Doa Turun Hujan",
      "arab": "اللَّهُمَّ صَيِّبًا نَافِعًا",
      "latin": "Allahumma shoyyiban nafi'an",
      "arti": "Ya Allah turunkanlah hujan yang bermanfaat"
    },
    {
      "title": "Doa Masuk Masjid",
      "arab": "اللّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ",
      "latin": "Allahumma iftah li abwaba rahmatik",
      "arti": "Ya Allah bukakanlah pintu rahmat-Mu"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        title: const Text("Doa Harian"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: doaList.length,
        itemBuilder: (context, index) {
          final doa = doaList[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DoaDetailPage(doa: doa),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 18),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: index % 2 == 0
                      ? [const Color(0xff0FA3B1), const Color(0xff3DDAD7)]
                      : [const Color(0xff4CAF50), const Color(0xff8BC34A)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 12,
                    color: Colors.black.withOpacity(0.08),
                    offset: const Offset(0, 6),
                  )
                ],
              ),
              child: Row(
                children: [
                  /// ICON
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.menu_book, color: Colors.white),
                  ),

                  const SizedBox(width: 16),

                  /// TEXT
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doa["title"]!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          doa["arti"]!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// ARROW
                  const Icon(Icons.arrow_forward_ios,
                      color: Colors.white, size: 16),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}