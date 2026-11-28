import 'package:flutter/material.dart';

import 'theme.dart';

class LandedApp extends StatelessWidget {
  const LandedApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = buildTowerTheme();
    return MaterialApp(
      title: 'Landed',
      debugShowCheckedModeBanner: false,
      theme: theme,
      darkTheme: theme,
      themeMode: ThemeMode.dark,
      home: const _HomePlaceholder(),
    );
  }
}

/// Temporary home until the login and feed screens land (Phase 0 and 1).
class _HomePlaceholder extends StatelessWidget {
  const _HomePlaceholder();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.flight_land,
                  size: 48,
                  color: TowerColors.primary,
                ),
                const SizedBox(height: 16),
                Text('Landed', style: text.headlineSmall),
                const SizedBox(height: 8),
                Text(
                  'Stop searching. Start landing.',
                  style: text.bodyMedium?.copyWith(
                    color: TowerColors.onSurfaceMuted,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
