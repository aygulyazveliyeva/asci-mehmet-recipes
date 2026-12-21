
import 'package:flutter/material.dart';
import 'tarif_detay_ekrani.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color brown = Color(0xFF75401F);
  static const Color cream = Color(0xFFFFF7ED);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,

      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        title: const Text(
          "Aşçı Mehmet'in Tarifleri",
          style: TextStyle(
            color: brown,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Icon(Icons.notifications_none, color: brown),
          SizedBox(width: 15),
        ],
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Tarif ara...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Kategoriler",
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: brown,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                category(Icons.restaurant, "Ana Yemek"),
                category(Icons.cake, "Tatlı"),
                category(Icons.eco, "Salata"),
                category(Icons.local_drink, "İçecek"),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              "Öne Çıkan Tarifler",
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: brown,
              ),
            ),

            const SizedBox(height: 15),

            recipeCard(
              context,
              "Tiramisu",
              "30 dk • Orta • 4 kişi",
              Icons.cake,
            ),

            recipeCard(
              context,
              "Kremalı Mantarlı Makarna",
              "20 dk • Kolay • 2 kişilik",
              Icons.restaurant,
            ),

            recipeCard(
              context,
              "Risotto",
              "35 dk • Orta • 3 kişilik",
              Icons.rice_bowl,
            ),
          ],
        ),
      ),
    );
  }

  static Widget category(IconData icon, String name) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: const Color(0xFFFFE1D0),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: brown, size: 27),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: const TextStyle(
            fontSize: 11,
            color: brown,
          ),
        ),
      ],
    );
  }

  static Widget recipeCard(
    BuildContext context,
    String name,
    String info,
    IconData icon,
  ) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TarifDetayEkrani(),
            ),
          );
        },

        leading: CircleAvatar(
          backgroundColor: const Color(0xFFFFE1D0),
          child: Icon(icon, color: brown),
        ),

        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(info),

        trailing: const Icon(
          Icons.favorite_border,
          color: brown,
        ),
      ),
    );
  }
}
