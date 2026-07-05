import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Placeholder screen. Wire this up to filter LibraryService.tracks by
/// title once you're ready to build real search.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Search coming soon', style: TextStyle(color: AppColors.dim)),
    );
  }
}
