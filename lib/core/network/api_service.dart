import 'dart:async';

import '../models/company_config.dart';
import '../../features/auctions/domain/auction_item.dart';

class ApiService {
  ApiService();

  static const Map<String, dynamic> _northstarConfig = {
    'companyId': 'northstar',
    'companyName': 'Northstar Auctions',
    'logoUrl': 'https://images.unsplash.com/photo-1560179707-f14e90ef3623?w=320',
    'currency': 'USD',
    'theme': {
      'primaryColor': '#0A84FF',
      'backgroundColor': '#FFFFFF',
    }
  };

  static const Map<String, dynamic> _atelierConfig = {
    'companyId': 'atelier',
    'companyName': 'Atelier House',
    'logoUrl': 'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=320',
    'currency': 'EUR',
    'theme': {
      'primaryColor': '#111111',
      'backgroundColor': '#FAFAF7',
    }
  };

  static const List<Map<String, dynamic>> _auctionPayload = [
    {
      'id': 'A-201',
      'title': '1962 Porsche 356 B',
      'imageUrl': 'https://images.unsplash.com/photo-1542362567-b07e54358753?w=1300',
      'currentBid': 158000,
      'endAt': '2026-03-30T18:15:00Z',
      'location': 'Los Angeles',
    },
    {
      'id': 'A-330',
      'title': 'Patek Philippe Calatrava',
      'imageUrl': 'https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=1300',
      'currentBid': 42000,
      'endAt': '2026-03-29T20:05:00Z',
      'location': 'Geneva',
    },
    {
      'id': 'A-909',
      'title': 'Basquiat Lithograph Set',
      'imageUrl': 'https://images.unsplash.com/photo-1579783902614-a3fb3927b6a5?w=1300',
      'currentBid': 78000,
      'endAt': '2026-03-31T11:40:00Z',
      'location': 'New York',
    },
  ];

  Future<CompanyConfig> fetchCompanyConfig(String companyId) async {
    await Future<void>.delayed(const Duration(milliseconds: 220));
    final Map<String, dynamic> payload = switch (companyId) {
      'atelier' => _atelierConfig,
      _ => _northstarConfig,
    };
    return CompanyConfig.fromJson(payload);
  }

  Future<List<AuctionItem>> fetchAuctions(String companyId) async {
    await Future<void>.delayed(const Duration(milliseconds: 260));
    return _auctionPayload.map(AuctionItem.fromJson).toList(growable: false);
  }

  Stream<List<AuctionItem>> watchLiveAuctions(String companyId) {
    final List<AuctionItem> base = _auctionPayload.map(AuctionItem.fromJson).toList();
    return Stream<List<AuctionItem>>.periodic(
      const Duration(seconds: 3),
      (int tick) {
        return base
            .asMap()
            .entries
            .map(
              (entry) => entry.value.copyWith(
                currentBid: entry.value.currentBid + ((tick + 1) * (entry.key + 1) * 15),
              ),
            )
            .toList(growable: false);
      },
    ).startWith(base);
  }
}

extension _StreamBootstrap<T> on Stream<T> {
  Stream<T> startWith(T value) async* {
    yield value;
    yield* this;
  }
}
