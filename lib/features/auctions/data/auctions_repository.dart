import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/config_service.dart';
import '../../../core/network/api_service.dart';
import '../domain/auction_item.dart';

final auctionsRepositoryProvider = Provider<AuctionsRepository>((ref) {
  return AuctionsRepository(ref.watch(apiServiceProvider));
});

class AuctionsRepository {
  const AuctionsRepository(this._apiService);

  final ApiService _apiService;

  Future<List<AuctionItem>> fetch(String companyId) {
    return _apiService.fetchAuctions(companyId);
  }

  Stream<List<AuctionItem>> watch(String companyId) {
    return _apiService.watchLiveAuctions(companyId);
  }
}

final auctionStreamProvider = StreamProvider<List<AuctionItem>>((ref) {
  final String companyId = ref.watch(selectedCompanyProvider);
  final AuctionsRepository repository = ref.watch(auctionsRepositoryProvider);
  return repository.watch(companyId);
});
