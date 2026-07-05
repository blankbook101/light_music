import 'package:flutter/material.dart';
import '../models/track.dart';
import '../theme/app_theme.dart';

class TrackTile extends StatelessWidget {
  final Track track;
  final bool isPlaying;
  final VoidCallback onTap;

  const TrackTile({
    super.key,
    required this.track,
    required this.isPlaying,
    required this.onTap,
  });

  String _formatDuration(int? ms) {
    if (ms == null) return '—';
    final d = Duration(milliseconds: ms);
    final minutes = d.inMinutes;
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: isPlaying ? AppColors.accent1.withOpacity(0.09) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.surface2,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: isPlaying ? AppColors.accent1 : AppColors.dim,
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    track.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: track.isLossless
                                ? AppColors.accent2.withOpacity(0.4)
                                : Colors.white.withOpacity(0.12),
                          ),
                        ),
                        child: Text(
                          track.extension.toUpperCase(),
                          style: TextStyle(
                            fontSize: 9,
                            color: track.isLossless ? AppColors.accent2 : AppColors.dim,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        track.isLossless ? 'Lossless' : 'Compressed',
                        style: const TextStyle(fontSize: 11.5, color: AppColors.dim),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Text(
              _formatDuration(track.durationMs),
              style: const TextStyle(fontSize: 12, color: AppColors.dim),
            ),
          ],
        ),
      ),
    );
  }
}
