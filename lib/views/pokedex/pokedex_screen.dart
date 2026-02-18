import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart'; // <--- 1. เพิ่ม Import

import '../../providers/history_provider.dart';
import '../../core/localization_provider.dart';

class PokedexScreen extends ConsumerWidget {
  const PokedexScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visitedShops = ref.watch(historyProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(tr(ref, 'pokedex_title')),
        centerTitle: true,
        backgroundColor: Colors.orange.shade200,
      ),
      body: visitedShops.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.menu_book, size: 80, color: Colors.grey.shade400)
                      .animate(
                        onPlay: (controller) =>
                            controller.repeat(reverse: true),
                      )
                      .moveY(
                        end: -10,
                        duration: 1000.ms,
                        curve: Curves.easeInOut,
                      ), // หนังสือลอยขึ้นลงเบาๆ
                  const SizedBox(height: 16),
                  Text(
                    tr(ref, 'pokedex_empty'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: visitedShops.length,
              itemBuilder: (context, index) {
                final shop = visitedShops[index];
                return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: Colors.deepOrange,
                          child: Icon(Icons.restaurant, color: Colors.white),
                        ),
                        title: Text(
                          shop.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          '${tr(ref, 'pokedex_date')}: ${shop.date}',
                        ),
                        trailing: const Icon(Icons.star, color: Colors.amber),
                      ),
                    )
                    // --- 🌟 2. ใส่ Staggered Animation ให้ List ค่อยๆ โผล่ทีละอัน ---
                    .animate(
                      delay: (index * 100).ms,
                    ) // ดีเลย์ตามลำดับ index (0ms, 100ms, 200ms...)
                    .fadeIn(duration: 300.ms)
                    .slideX(begin: 0.2, curve: Curves.easeOutQuad);
              },
            ),
    );
  }
}
