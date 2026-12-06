import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router/app_router.dart';
import 'theme/app_theme.dart';
import 'widgets/ui.dart';

void main() {
  runApp(const ProviderScope(child: ProofApp()));
}

class ProofApp extends StatelessWidget {
  const ProofApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Proof',
      debugShowCheckedModeBanner: false,
      theme: ProofTheme.light(),
      routerConfig: appRouter,
      builder: (context, child) {
        return ProofFrame(child: child ?? const SizedBox.shrink());
      },
    );
  }
}
