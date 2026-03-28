import 'package:flutter/foundation.dart';

@immutable
class AuctionItem {
  const AuctionItem({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.currentBid,
    required this.endAt,
    required this.location,
  });

  final String id;
  final String title;
  final String imageUrl;
  final double currentBid;
  final DateTime endAt;
  final String location;

  AuctionItem copyWith({
    double? currentBid,
    DateTime? endAt,
  }) {
    return AuctionItem(
      id: id,
      title: title,
      imageUrl: imageUrl,
      currentBid: currentBid ?? this.currentBid,
      endAt: endAt ?? this.endAt,
      location: location,
    );
  }

  factory AuctionItem.fromJson(Map<String, dynamic> json) {
    return AuctionItem(
      id: json['id'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      currentBid: (json['currentBid'] as num).toDouble(),
      endAt: DateTime.parse(json['endAt'] as String),
      location: json['location'] as String,
    );
  }
}
