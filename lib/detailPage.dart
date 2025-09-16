import 'package:flutter/material.dart';

/// 遷移先のページ
class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          "$title の画面です",
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
