import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Recipe {
  final String title;
  final String description;
  final String imageUrl;
  final String time;
  final String servings;
  final String difficulty;

  const Recipe({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.time,
    required this.servings,
    required this.difficulty,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe List',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: const RecipeListPage(),
    );
  }
}

class RecipeListPage extends StatelessWidget {
  const RecipeListPage({super.key});

  final List<Recipe> recipes = const [
    Recipe(
      title: "トマトパスタ",
      description: "シンプルで美味しいトマトソースのパスタ",
      imageUrl:
          "https://images.unsplash.com/photo-1604908177522-4a1d6f2c5f6b?w=600&auto=format",
      time: "15分",
      servings: "2人分",
      difficulty: "初心者向け",
    ),
    Recipe(
      title: "野菜炒め",
      description: "栄養満点の簡単野菜炒め",
      imageUrl:
          "https://images.unsplash.com/photo-1604908517991-6e47d3e7f24c?w=600&auto=format",
      time: "10分",
      servings: "3人分",
      difficulty: "初心者向け",
    ),
    Recipe(
      title: "季節野菜のグリル",
      description: "旬の野菜を使ったヘルシーグリル料理",
      imageUrl:
          "https://images.unsplash.com/photo-1604908172754-3b63d315ff78?w=600&auto=format",
      time: "25分",
      servings: "3人分",
      difficulty: "中級者向け",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("おいしさのクック"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text(
              "AI と一緒に料理を楽しもう",
              style: TextStyle(fontSize: 16),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: recipes.length,
              itemBuilder: (context, index) {
                final recipe = recipes[index];
                return RecipeCard(recipe: recipe);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class RecipeCard extends StatelessWidget {
  final Recipe recipe;

  const RecipeCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 画像
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              recipe.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              cacheWidth: 600,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return SizedBox(
                  height: 200,
                  child: Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              (loadingProgress.expectedTotalBytes ?? 1)
                          : null,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 200,
                  color: Colors.grey[300],
                  child: const Center(child: Icon(Icons.error)),
                );
              },
            ),
          ),

          // テキスト部分
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // タイトルと難易度を横並び
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        recipe.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    // 難易度をタグ風に
                    Chip(
                      label: Text(
                        recipe.difficulty,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      backgroundColor: Colors.transparent,
                      shape: StadiumBorder(
                        side: BorderSide(),
                      ),
                      visualDensity:
                          const VisualDensity(horizontal: -4, vertical: -4),
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                // 説明
                Text(recipe.description),
                const SizedBox(height: 8),

                // 情報（時間・人数）
                Row(
                  children: [
                    const Icon(Icons.timer, size: 16),
                    const SizedBox(width: 4),
                    Text(recipe.time),
                    const SizedBox(width: 12),
                    const Icon(Icons.person, size: 16),
                    const SizedBox(width: 4),
                    Text(recipe.servings),
                  ],
                ),
                const SizedBox(height: 8),

                // タグ & 音声対応
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Wrap(
                      spacing: 6,
                      children: const [
                        Chip(
                          label: Text("パスタ"),
                          visualDensity:
                              VisualDensity(horizontal: -4, vertical: -4),
                        ),
                        Chip(
                          label: Text("トマト"),
                          visualDensity:
                              VisualDensity(horizontal: -4, vertical: -4),
                        ),
                      ],
                    ),
                    const Text(
                      "音声対応",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ボタン
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("${recipe.title} を開始します")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text("このレシピで料理を始める"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
