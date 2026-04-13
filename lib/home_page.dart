import 'package:flutter/material.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('My App'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // Banner atas
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 120,
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue[300],
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 120,
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.green[300],
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ],
            ),

            // Menu icon
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  itemCard(Icons.home, 'Home'),
                  itemCard(Icons.person, 'Profile'),
                  itemCard(Icons.settings, 'Settings'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Deskripsi
            const Padding(
              padding: EdgeInsets.all(15),
              child: Text(
                'Ini adalah contoh tampilan aplikasi sederhana dengan layout modern menggunakan Flutter.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),

            const SizedBox(height: 20),

            // Tombol ke profile
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfilePage(),
                  ),
                );
              },
              child: const Text('Buka Profile'),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget itemCard(IconData icon, String title) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, size: 35, color: Colors.white),
        ),
        const SizedBox(height: 10),
        Text(title),
      ],
    );
  }
}