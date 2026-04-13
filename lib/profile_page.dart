import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[100],
      appBar: AppBar(
        backgroundColor: Colors.yellow[700],
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔶 2 KOTAK ATAS (ADA SILANG)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                boxSilang(),
                boxSilang(),
              ],
            ),

            const SizedBox(height: 25),

            // 🔶 3 MENU
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                menuItem("Menu 1"),
                menuItem("Menu 2"),
                menuItem("Menu 3"),
              ],
            ),

            const SizedBox(height: 25),

            // 🔶 DESKRIPSI
            const Text(
              "Ini adalah deskripsi singkat dari widget",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            const Text(
              "Widget pada Flutter digunakan untuk membangun tampilan aplikasi. "
              "Semua elemen seperti teks, gambar, dan layout merupakan bagian dari widget.",
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // 🔷 KOTAK + SILANG
  Widget boxSilang() {
    return Container(
      width: 140,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.yellow[200],
        border: Border.all(color: Colors.black),
      ),
      child: CustomPaint(
        painter: XPainter(),
      ),
    );
  }

  // 🔷 MENU ITEM
  Widget menuItem(String title) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.black),
          ),
        ),
        const SizedBox(height: 8),
        Text(title),
      ],
    );
  }
}

// 🔥 PAINTER GARIS SILANG
class XPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;

    canvas.drawLine(Offset(0, 0), Offset(size.width, size.height), paint);
    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}