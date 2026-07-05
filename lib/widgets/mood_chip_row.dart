import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MoodChipRow extends StatefulWidget {
  const MoodChipRow({super.key});

  @override
  State<MoodChipRow> createState() => _MoodChipRowState();
}

class _MoodChipRowState extends State<MoodChipRow> {
  static const moods = ['All', 'Focus', 'Chill', 'Energy', 'Late night'];
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: moods.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final active = index == _selected;
          return GestureDetector(
            onTap: () => setState(() => _selected = index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: active ? AppColors.accent1.withOpacity(0.16) : AppColors.surface,
                border: Border.all(
                  color: active
                      ? AppColors.accent1.withOpacity(0.4)
                      : Colors.white.withOpacity(0.07),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                moods[index],
                style: TextStyle(
                  fontSize: 13,
                  color: active ? AppColors.text : AppColors.dim,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
