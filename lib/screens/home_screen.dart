import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/library_service.dart';
import '../services/player_service.dart';
import '../theme/app_theme.dart';
import '../widgets/now_playing_card.dart';
import '../widgets/mood_chip_row.dart';
import '../widgets/track_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final library = context.watch<LibraryService>();
    final playerService = context.watch<PlayerService>();

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: ListView(
        padding: const EdgeInsets.only(bottom: 120),
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/icon/app_icon.png',
                  width: 26,
                  height: 26,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 9),
              Text('Light Music', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_greeting(), style: const TextStyle(fontSize: 12.5, color: AppColors.dim)),
                  const SizedBox(height: 4),
                  Text('Your library', style: Theme.of(context).textTheme.headlineMedium),
                ],
              ),
              GestureDetector(
                onTap: library.importTracks,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.surface2,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white.withOpacity(0.07)),
                  ),
                  child: const Icon(Icons.add_rounded, color: AppColors.text),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const NowPlayingCard(),
          const SizedBox(height: 22),
          Text('Moods', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          const MoodChipRow(),
          const SizedBox(height: 26),
          Text('Recently added', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (library.tracks.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 30),
              child: Text(
                'Your library is empty.\nTap + to import MP3, AAC, FLAC, WAV, OGG, OPUS and more.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: AppColors.dim, height: 1.6),
              ),
            )
          else
            ...library.tracks.asMap().entries.map((entry) {
              final index = entry.key;
              final track = entry.value;
              final isCurrent = playerService.currentTrack?.id == track.id;
              return TrackTile(
                track: track,
                isPlaying: isCurrent,
                onTap: () => playerService.playQueue(library.tracks, index),
              );
            }),
        ],
      ),
    );
  }
}
