import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// -------------------- Recipe クラス --------------------
class Recipe {
  final String title;
  final String imageUrl;
  final String difficulty;
  final String cookTime;

  const Recipe({
    required this.title,
    required this.imageUrl,
    required this.difficulty,
    required this.cookTime,
  });
}

// -------------------- MyApp --------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Tiles',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const RecipeListPage(),
    );
  }
}

// -------------------- レシピ一覧ページ --------------------
class RecipeListPage extends StatelessWidget {
  const RecipeListPage({super.key});

  final List<Recipe> sample = const [
    Recipe(
      title: "トマトパスタ",
      imageUrl: "https://images.unsplash.com/photo-1604908177522-4a1d6f2c5f6b",
      difficulty: "簡単",
      cookTime: "20 分",
    ),
    Recipe(
      title: "和風ハンバーグ",
      imageUrl: "https://images.unsplash.com/photo-1551218808-94e220e084d2",
      difficulty: "中級",
      cookTime: "40 分",
    ),
    Recipe(
      title: "抹茶パンケーキ",
      imageUrl: "https://images.unsplash.com/photo-1504674900247-0877df9cc836",
      difficulty: "上級",
      cookTime: "50 分",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('レシピ一覧')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: sample.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final recipe = sample[index];
          return RecipeTile(
            recipe: recipe,
            onStart: () {
              // 料理開始ボタン押下時の処理
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${recipe.title} を開始します')),
              );
            },
            onTap: () {
              // タイル全体をタップしたときの処理（詳細ページ遷移など）
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RecipeDetailPage(recipe: recipe),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// -------------------- レシピタイル --------------------
class RecipeTile extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onStart;
  final VoidCallback? onTap;

  const RecipeTile({
    super.key,
    required this.recipe,
    required this.onStart,
    this.onTap,
  });

  Widget _buildDifficultyChip(String difficulty) {
    Color color;
    switch (difficulty) {
      case '簡単':
        color = Colors.green;
        break;
      case '中級':
        color = Colors.orange;
        break;
      case '上級':
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }
    return Chip(
      label: Text(difficulty, style: const TextStyle(color: Colors.white)),
      backgroundColor: color,
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              // 写真
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  recipe.imageUrl,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey[200],
                    child: const Icon(Icons.broken_image, size: 40),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // テキストとボタン（縦方向）
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 料理名
                    Text(
                      recipe.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // 難易度と時間（横並び）
                    Row(
                      children: [
                        _buildDifficultyChip(recipe.difficulty),
                        const SizedBox(width: 8),
                        const Icon(Icons.timer, size: 16),
                        const SizedBox(width: 4),
                        Text(recipe.cookTime),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // 右下にボタンを配置するために Spacer を使う
                    Row(
                      children: [
                        const Spacer(),
                        ElevatedButton.icon(
                          onPressed: onStart,
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('料理開始'),
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -------------------- レシピ詳細ページ --------------------
class RecipeDetailPage extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetailPage({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(recipe.title, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 12),
            Text('難易度: ${recipe.difficulty}'),
            const SizedBox(height: 8),
            Text('調理時間: ${recipe.cookTime}'),
          ],
        ),
      ),
    );
  }
}
