import 'package:flutter/material.dart';
import '../pages/detail_page.dart';

class SearchTab extends StatefulWidget {
  const SearchTab({super.key});

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  final List<Map<String, String>> recipes = [
    {
      "name": "Nasi Goreng",
      "image":
          "https://images.tokopedia.net/img/JFrBQq/2022/8/9/886e7849-85fb-42c0-95dc-0a1839234615.jpg",
      "desc": "Nasi goreng khas Indonesia dengan bumbu sederhana.",
      "ingredients":
          "Nasi\nTelur\nBawang putih\nKecap manis\nGaram\nMinyak goreng",
      "steps":
          "1. Panaskan minyak.\n2. Tumis bawang putih.\n3. Masukkan telur.\n4. Tambahkan nasi dan kecap.\n5. Aduk hingga matang.",
    },

    {
      "name": "Mie Goreng",
      "image":
          "https://images.unsplash.com/photo-1612929633738-8fe44f7ec841?auto=format&fit=crop&w=400",
      "desc": "Mie goreng lezat dengan sayuran dan telur.",
      "ingredients": "Mie\nTelur\nBawang putih\nKecap manis\nKol\nMinyak",
      "steps":
          "1. Rebus mie.\n2. Tumis bawang putih.\n3. Masukkan telur.\n4. Tambahkan mie.\n5. Aduk hingga matang.",
    },

    {
      "name": "Sate Ayam",
      "image":
          "https://images.unsplash.com/photo-1604909052743-94e838986d24?auto=format&fit=crop&w=400",
      "desc": "Sate ayam dengan bumbu kacang.",
      "ingredients": "Daging ayam\nTusuk sate\nBumbu kacang\nKecap manis",
      "steps":
          "1. Potong ayam.\n2. Tusuk sate.\n3. Panggang di atas arang.\n4. Olesi kecap.\n5. Sajikan dengan bumbu kacang.",
    },

    {
      "name": "Bakso",
      "image":
          "https://awsimages.detik.net.id/community/media/visual/2019/08/12/dca21bf3-923c-486f-bc2e-a3dcd759b1df_43.jpeg?w=600&q=90",
      "desc": "Bakso sapi dengan kuah gurih.",
      "ingredients": "Bakso sapi\nMie\nDaun bawang\nBawang goreng\nKaldu",
      "steps":
          "1. Rebus air kaldu.\n2. Masukkan bakso.\n3. Tambahkan mie.\n4. Sajikan dengan daun bawang.",
    },

    {
      "name": "Ayam Goreng",
      "image":
          "https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?auto=format&fit=crop&w=400",
      "desc": "Ayam goreng renyah dengan bumbu rempah.",
      "ingredients": "Ayam\nBawang putih\nKetumbar\nGaram\nMinyak goreng",
      "steps":
          "1. Marinasi ayam.\n2. Panaskan minyak.\n3. Goreng ayam.\n4. Sajikan hangat.",
    },
  ];

  List<Map<String, String>> filteredRecipes = [];

  @override
  void initState() {
    super.initState();
    filteredRecipes = recipes;
  }

  void searchRecipe(String keyword) {
    setState(() {
      filteredRecipes = recipes.where((recipe) {
        return recipe["name"]!.toLowerCase().contains(keyword.toLowerCase());
      }).toList();
    });
  }

  Widget recipeImage(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: Image.network(
        url,
        width: 60,
        height: 60,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(Icons.fastfood, size: 40);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),

        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            onChanged: searchRecipe,
            decoration: InputDecoration(
              hintText: "Cari resep...",
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),

        Expanded(
          child: ListView.builder(
            itemCount: filteredRecipes.length,
            itemBuilder: (context, index) {
              final recipe = filteredRecipes[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

                child: ListTile(
                  leading: recipeImage(recipe["image"]!),

                  title: Text(recipe["name"]!),

                  subtitle: Text(
                    recipe["desc"]!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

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
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
