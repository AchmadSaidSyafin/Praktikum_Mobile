import 'package:flutter/material.dart';

void main() {
  runApp(MountApp());
}

class MountApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
      theme: ThemeData(
        primarySwatch: Colors.grey,
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> quickActions = [
    {"title": "Cek Cuaca", "subtitle": "Prakiraan cuaca gunung"},
    {"title": "Emergency", "subtitle": "Kontak darurat"},
    {"title": "Tips Keselamatan", "subtitle": "Panduan pendakian aman"},
    {"title": "Komunitas", "subtitle": "Bergabung dengan pendaki"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Beranda",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.terrain),
            label: "Gunung",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist),
            label: "Checklist",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud),
            label: "Cuaca",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profil",
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              "Selamat Datang, Pendaki!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "Jelajahi gunung-gunung terbaik Indonesia",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // Aksi Cepat
            const Text(
              "Aksi Cepat",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: quickActions.length,
              itemBuilder: (context, index) {
                final item = quickActions[index];
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey.shade200,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 20,
                          width: 40,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 6),
                        Text(item['title'],
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 14)),
                        Text(item['subtitle'],
                            style: const TextStyle(
                                fontSize: 11, color: Colors.black54)),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Gunung Populer
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Gunung Populer",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Lihat Semua",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Contoh Card Gunung Wireframe
            buildMountainCardWireframe("Gunung Bromo", "Jawa Timur", "1-2 hari"),
            const SizedBox(height: 10),
            buildMountainCardWireframe("Gunung Semeru", "Jawa Timur", "3-4 hari"),
          ],
        ),
      ),
    );
  }

  // Card Gunung versi wireframe
  Widget buildMountainCardWireframe(String title, String location, String duration) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade400),
        color: Colors.grey.shade200,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Kotak untuk gambar
          Container(
            height: 150,
            width: double.infinity,
            color: Colors.grey.shade400,
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(location, style: const TextStyle(color: Colors.black54)),
                const SizedBox(height: 4),
                Text(duration, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
