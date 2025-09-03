import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text("Yeni Column & Row Tasarımı"),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        elevation: 4,
        shadowColor: Colors.black26,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Üst Başlık Kutusu (Gradient)
            Container(
              height: 80,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF7F7FD5),
                    Color(0xFF86A8E7),
                    Color(0xFF91EAE4),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                    color: Colors.black.withOpacity(0.2),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Text(
                "Hoş Geldin Cemre!",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Üstteki 3 kutu (Row)
            Row(
              children: [
                Expanded(child: _buildBox("Kutu 1", const Color(0xFFf7b267))),
                const SizedBox(width: 10),
                Expanded(child: _buildBox("Kutu 2", const Color(0xFF70d6ff))),
                const SizedBox(width: 10),
                Expanded(child: _buildBox("Kutu 3", const Color(0xFFff70a6))),
              ],
            ),
            const SizedBox(height: 20),

            // Alttaki 2 kutu (Column)
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: _buildBox("Alt Kutu A", const Color(0xFF9b5de5)),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: _buildBox("Alt Kutu B", const Color(0xFF00f5d4)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Tekrarlayan kutu tasarımı
  Widget _buildBox(String text, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            blurRadius: 6,
            offset: const Offset(0, 4),
            color: Colors.black.withOpacity(0.15),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
