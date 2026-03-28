import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BidWidget extends StatefulWidget {
  const BidWidget({
    required this.currency,
    required this.currentBid,
    required this.onBidPlaced,
    super.key,
  });

  final String currency;
  final double currentBid;
  final ValueChanged<double> onBidPlaced;

  @override
  State<BidWidget> createState() => _BidWidgetState();
}

class _BidWidgetState extends State<BidWidget> {
  late final TextEditingController _controller;
  late final NumberFormat _numberFormat;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _numberFormat = NumberFormat.simpleCurrency(name: widget.currency);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Place Bid', style: theme.textTheme.titleLarge),
          const SizedBox(height: 20),
          TextField(
            controller: _controller,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: theme.textTheme.displayMedium,
            decoration: const InputDecoration(hintText: 'Amount'),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                final double? value = double.tryParse(_controller.text);
                if (value == null || value <= widget.currentBid) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Enter a higher amount')),
                  );
                  return;
                }
                widget.onBidPlaced(value);
                Navigator.of(context).pop();
              },
              child: const Text('Confirm'),
            ),
          ),
        ],
      ),
    );
  }
}
