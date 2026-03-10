import 'package:flutter/material.dart';
import '../pages/detail_page.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  final List<Map<String, String>> recipes = const [
    {
      "name": "Burger",
      "image": "https://images.unsplash.com/photo-1550547660-d9450f859349",
      "desc": "Juicy beef burger with cheese.",
      "ingredients":
          "Burger bun\nBeef patty\nCheese\nLettuce\nTomato\nMayonnaise",
      "steps":
          "1. Panggang beef patty.\n2. Panggang roti burger.\n3. Susun roti, patty, cheese, sayur.\n4. Tambahkan saus.\n5. Tutup dengan roti.",
    },
    {
      "name": "Fried Rice",
      "image": "https://images.unsplash.com/photo-1604908176997-125f25cc6f3d",
      "desc": "Indonesian fried rice.",
      "ingredients":
          "Nasi\nTelur\nBawang putih\nKecap manis\nGaram\nAyam suwir",
      "steps":
          "1. Panaskan minyak.\n2. Tumis bawang putih.\n3. Masukkan telur.\n4. Tambahkan nasi dan kecap.\n5. Aduk hingga matang.",
    },
    {
      "name": "Pizza",
      "image": "https://images.unsplash.com/photo-1593560708920-61dd98c46a4e",
      "desc": "Classic Italian pizza with cheese.",
      "ingredients":
          "Pizza dough\nTomato sauce\nMozzarella\nPepperoni\nOlive oil",
      "steps":
          "1. Siapkan adonan pizza.\n2. Oleskan saus tomat.\n3. Tambahkan mozzarella.\n4. Panggang 15 menit.\n5. Sajikan hangat.",
    },
    {
      "name": "Chicken Salad",
      "image": "https://images.unsplash.com/photo-1546069901-ba9599a7e63c",
      "desc": "Healthy chicken salad.",
      "ingredients": "Dada ayam\nSelada\nTomat\nMentimun\nMayonnaise\nLemon",
      "steps":
          "1. Panggang ayam.\n2. Potong sayuran.\n3. Campurkan.\n4. Tambahkan dressing.\n5. Sajikan.",
    },
    {
      "name": "Pancakes",
      "image": "https://images.unsplash.com/photo-1506084868230-bb9d95c24759",
      "desc": "Soft fluffy pancakes.",
      "ingredients": "Tepung\nTelur\nSusu\nGula\nBaking powder\nButter",
      "steps":
          "1. Campur bahan.\n2. Aduk rata.\n3. Tuang ke pan.\n4. Masak hingga kecoklatan.\n5. Sajikan.",
    },
    {
      "name": "Soft Cookies",
      "image": "https://images.unsplash.com/photo-1499636136210-6f4ee915583e",
      "desc": "Fresh chocolate chip cookies.",
      "ingredients": "Tepung\nMentega\nGula\nTelur\nChocolate chips",
      "steps":
          "1. Campur mentega dan gula.\n2. Tambahkan telur.\n3. Masukkan tepung.\n4. Tambahkan chocolate chips.\n5. Panggang.",
    },

    {
      "name": "Bakmi Goreng",
      "image": "https://images.unsplash.com/photo-1612929633738-8fe44f7ec841",
      "desc": "Indonesian fried noodles.",
      "ingredients": "Mie\nBawang putih\nTelur\nKecap manis\nAyam",
      "steps":
          "1. Rebus mie.\n2. Tumis bawang putih.\n3. Masukkan telur.\n4. Tambahkan mie.\n5. Aduk.",
    },
    {
      "name": "Chocolate Cake",
      "image": "https://images.unsplash.com/photo-1578985545062-69928b1d9587",
      "desc": "Soft chocolate cake.",
      "ingredients": "Tepung\nCoklat bubuk\nTelur\nGula\nButter",
      "steps":
          "1. Campur bahan.\n2. Aduk rata.\n3. Tuang ke loyang.\n4. Panggang 30 menit.\n5. Sajikan.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recipe App")),

      body: GridView.builder(
        padding: const EdgeInsets.all(12),

        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1,
        ),

        itemCount: recipes.length,

        itemBuilder: (context, index) {
          final recipe = recipes[index];

          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    name: recipe["name"]!,
                    image: recipe["image"]!,
                    desc: recipe["desc"]!,
                    ingredients: recipe["ingredients"]!,
                    steps: recipe["steps"]!,
                  ),
                ),
              );
            },

            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Image.network(
                      recipe["image"]!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      recipe["name"]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
