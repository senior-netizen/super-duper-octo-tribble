import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/config/config_service.dart';
import '../../../bidding/presentation/widgets/bid_widget.dart';
import '../../domain/auction_item.dart';

class AuctionDetailScreen extends ConsumerWidget {
  const AuctionDetailScreen({required this.item, super.key});

  final AuctionItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(companyConfigProvider).value;
    final String currency = config?.currency ?? 'USD';
    final NumberFormat formatter = NumberFormat.simpleCurrency(name: currency);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_ios_new),
                ),
              ),
              Expanded(
                child: Hero(
                  tag: item.id,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Image.network(item.imageUrl, fit: BoxFit.cover),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 8),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                switchInCurve: Curves.easeOut,
                child: Text(
                  formatter.format(item.currentBid),
                  key: ValueKey<double>(item.currentBid),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                item.location,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54),
              ),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: () {
                  showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => Padding(
                      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                      child: BidWidget(
                        currency: currency,
                        currentBid: item.currentBid,
                        onBidPlaced: (double _) {},
                      ),
                    ),
                  );
                },
                child: const Text('Place Bid'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
