import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/config_service.dart';
import '../../data/auctions_repository.dart';
import '../../domain/auction_item.dart';
import '../widgets/auction_tile.dart';
import 'auction_detail_screen.dart';

class AuctionListScreen extends ConsumerWidget {
  const AuctionListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<AuctionItem>> auctions = ref.watch(auctionStreamProvider);
    final config = ref.watch(companyConfigProvider).value;

    return Scaffold(
      appBar: AppBar(
        title: Text(config?.companyName ?? 'Auctions'),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              final String current = ref.read(selectedCompanyProvider);
              ref.read(selectedCompanyProvider.notifier).state = current == 'northstar' ? 'atelier' : 'northstar';
            },
            child: const Text('Switch'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: auctions.when(
          loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 1.8)),
          error: (Object error, StackTrace trace) => Center(child: Text('Unavailable: $error')),
          data: (List<AuctionItem> list) {
            return GridView.builder(
              padding: const EdgeInsets.only(top: 16, bottom: 32),
              itemCount: list.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 36,
                childAspectRatio: 0.87,
              ),
              itemBuilder: (BuildContext context, int index) {
                final AuctionItem item = list[index];
                return AuctionTile(
                  item: item,
                  currency: config?.currency ?? 'USD',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => AuctionDetailScreen(item: item),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
