import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/company_config.dart';
import '../network/api_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

final selectedCompanyProvider = StateProvider<String>((ref) => 'northstar');

final companyConfigProvider = FutureProvider<CompanyConfig>((ref) async {
  final String companyId = ref.watch(selectedCompanyProvider);
  final ApiService apiService = ref.watch(apiServiceProvider);
  return apiService.fetchCompanyConfig(companyId);
});
