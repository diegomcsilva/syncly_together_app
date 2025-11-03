
// lib/widgets/memory_card.dart

import 'package:flutter/material.dart';

class MemoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? imageUrl;
  const MemoryCard({Key? key, required this.title, required this.subtitle, this.imageUrl}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: imageUrl == null ? const Icon(Icons.photo) : Image.network(imageUrl!),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}