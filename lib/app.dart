import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/design/theme/app_theme.dart';
import 'core/routing/app_router.dart';

class SwasthioApp extends ConsumerWidget {
  const SwasthioApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Swasthio',
      debugShowCheckedModeBanner: false,
      theme: SwasthioTheme.dark,
      darkTheme: SwasthioTheme.dark,
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}
