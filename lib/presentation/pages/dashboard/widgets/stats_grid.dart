// lib/presentation/pages/dashboard/widgets/stats_grid.dart
import 'package:flutter/material.dart';

class StatsGrid extends StatelessWidget {
  final Map<String, dynamic> statsData;

  const StatsGrid({super.key, required this.statsData});

  @override
  Widget build(BuildContext context) {
    final entries = statsData.entries.toList();
    final crossAxisCount = MediaQuery.of(context).size.width > 600 ? 4 : 2;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
        ),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: entries.length,
        itemBuilder: (context, index) {
          final entry = entries[index];
          final colors = [Colors.blue, Colors.green, Colors.orange, Colors.purple];
          
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    entry.value.toString(),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colors[index % colors.length],
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    entry.key,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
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