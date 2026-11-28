import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router.dart';
import 'theme.dart';

class LandedApp extends ConsumerWidget {
  const LandedApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = buildTowerTheme();
    return MaterialApp.router(
      title: 'Landed',
      debugShowCheckedModeBanner: false,
      theme: theme,
      darkTheme: theme,
      themeMode: ThemeMode.dark,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
