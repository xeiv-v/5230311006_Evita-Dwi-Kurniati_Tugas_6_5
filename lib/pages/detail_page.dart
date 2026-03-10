import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String name;
  final String image;
  final String desc;
  final String ingredients;
  final String steps;

  const DetailPage({
    super.key,
    required this.name,
    required this.image,
    required this.desc,
    required this.ingredients,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name), centerTitle: true),

      body: ListView(
        children: [
          // gambar makanan
          Image.network(
            image,
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 16),

          // deskripsi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(desc, style: const TextStyle(fontSize: 16)),
          ),

          const SizedBox(height: 20),

          // bahan
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Bahan",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(ingredients, style: const TextStyle(fontSize: 15)),
          ),

          const SizedBox(height: 20),

          // cara memasak
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Cara Memasak",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(steps, style: const TextStyle(fontSize: 15)),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
