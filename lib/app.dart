import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/config/config_service.dart';
import 'core/theme/theme.dart';
import 'features/auctions/presentation/screens/auction_list_screen.dart';

class AuctionApp extends ConsumerWidget {
  const AuctionApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final configState = ref.watch(companyConfigProvider);

    return configState.when(
      loading: () => const _BootApp(),
      error: (Object error, StackTrace _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Center(child: Text('Boot failed: $error'))),
      ),
      data: (config) => AnimatedTheme(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        data: AppTheme.build(config),
        child: MaterialApp(
          title: config.companyName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.build(config),
          home: const AuctionListScreen(),
        ),
      ),
    );
  }
}

class _BootApp extends StatelessWidget {
  const _BootApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 1.7),
          ),
        ),
      ),
    );
  }
}
