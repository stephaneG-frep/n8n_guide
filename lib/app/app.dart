import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/providers/user_state_provider.dart';
import 'router.dart';
import 'theme.dart';

class N8nGuideApp extends ConsumerWidget {
  const N8nGuideApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final userState = ref.watch(userStateProvider);

    return MaterialApp.router(
      title: 'n8n Guide',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: userState.themeMode,
      routerConfig: router,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);
        return MediaQuery(
          data: mediaQuery.copyWith(disableAnimations: userState.reduceMotion),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
