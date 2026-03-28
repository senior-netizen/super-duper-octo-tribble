import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/auction_item.dart';

class AuctionTile extends StatelessWidget {
  const AuctionTile({
    required this.item,
    required this.currency,
    required this.onTap,
    super.key,
  });

  final AuctionItem item;
  final String currency;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final NumberFormat formatter = NumberFormat.simpleCurrency(name: currency);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Hero(
              tag: item.id,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.network(
                  item.imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleLarge),
          const SizedBox(height: 6),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeInOut,
            child: Text(
              formatter.format(item.currentBid),
              key: ValueKey<String>('${item.id}-${item.currentBid}'),
              style: theme.textTheme.headlineLarge,
            ),
          ),
          const SizedBox(height: 4),
          Text(_countdown(item.endAt), style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54)),
        ],
      ),
    );
  }

  String _countdown(DateTime endAt) {
    final Duration remaining = endAt.toUtc().difference(DateTime.now().toUtc());
    if (remaining.isNegative) return 'Closed';
    final int hours = remaining.inHours;
    final int minutes = remaining.inMinutes.remainder(60);
    return '${hours}h ${minutes}m';
  }
}
