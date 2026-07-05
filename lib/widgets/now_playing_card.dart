import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/player_service.dart';
import '../theme/app_theme.dart';
import 'gradient_progress_ring.dart';

class NowPlayingCard extends StatelessWidget {
  const NowPlayingCard({super.key});

  @override
  Widget build(BuildContext context) {
    final playerService = context.watch<PlayerService>();
    final track = playerService.currentTrack;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.surface, AppColors.surface2],
        ),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
      ),
      child: Column(
        children: [
          StreamBuilder<Duration>(
            stream: playerService.positionStream,
            builder: (context, snapshot) {
              final position = snapshot.data ?? Duration.zero;
              final duration = playerService.player.duration ?? Duration.zero;
              final progress = duration.inMilliseconds == 0
                  ? 0.0
                  : position.inMilliseconds / duration.inMilliseconds;

              return GradientProgressRing(
                progress: progress,
                child: Container(
                  width: 128,
                  height: 128,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage('assets/icon/app_icon.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          Text(
            track?.title ?? 'Nothing playing yet',
            style: Theme.of(context).textTheme.titleMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (track != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: track.isLossless
                          ? AppColors.accent2.withOpacity(0.4)
                          : Colors.white.withOpacity(0.14),
                    ),
                  ),
                  child: Text(
                    track.extension.toUpperCase(),
                    style: TextStyle(
                      fontSize: 9.5,
                      letterSpacing: 0.5,
                      color: track.isLossless ? AppColors.accent2 : AppColors.dim,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Text(
                track == null
                    ? 'Import a track to begin'
                    : (track.isLossless ? 'Lossless' : 'Compressed'),
                style: const TextStyle(fontSize: 13, color: AppColors.dim),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: playerService.previous,
                icon: const Icon(Icons.skip_previous_rounded, color: AppColors.text),
                iconSize: 26,
              ),
              const SizedBox(width: 16),
              _PlayButton(playerService: playerService),
              const SizedBox(width: 16),
              IconButton(
                onPressed: playerService.next,
                icon: const Icon(Icons.skip_next_rounded, color: AppColors.text),
                iconSize: 26,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlayButton extends StatelessWidget {
  final PlayerService playerService;
  const _PlayButton({required this.playerService});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: playerService.playingStream,
      builder: (context, snapshot) {
        final playing = snapshot.data ?? false;
        return GestureDetector(
          onTap: playerService.togglePlayPause,
          child: Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.accent1, AppColors.accent2],
              ),
            ),
            child: Icon(
              playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
              color: const Color(0xFF1A1210),
              size: 26,
            ),
          ),
        );
      },
    );
  }
}
