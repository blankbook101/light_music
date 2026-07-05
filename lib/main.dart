import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/library_service.dart';
import 'services/player_service.dart';
import 'theme/app_theme.dart';
import 'screens/root_shell.dart';

void main() {
  runApp(const LightMusicApp());
}

class LightMusicApp extends StatelessWidget {
  const LightMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LibraryService()),
        ChangeNotifierProvider(create: (_) => PlayerService()),
      ],
      child: MaterialApp(
        title: 'Light Music',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const RootShell(),
      ),
    );
  }
}
