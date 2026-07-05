import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/library_service.dart';
import '../services/player_service.dart';
import '../theme/app_theme.dart';
import '../widgets/track_tile.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final library = context.watch<LibraryService>();
    final playerService = context.watch<PlayerService>();

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Library', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          Expanded(
            child: library.tracks.isEmpty
                ? const Center(
                    child: Text('No tracks yet', style: TextStyle(color: AppColors.dim)),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 120),
                    itemCount: library.tracks.length,
                    itemBuilder: (context, index) {
                      final track = library.tracks[index];
                      final isCurrent = playerService.currentTrack?.id == track.id;
                      return TrackTile(
                        track: track,
                        isPlaying: isCurrent,
                        onTap: () => playerService.playQueue(library.tracks, index),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
