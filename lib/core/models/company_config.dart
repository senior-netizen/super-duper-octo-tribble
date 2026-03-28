import 'package:flutter/foundation.dart';

@immutable
class CompanyConfig {
  const CompanyConfig({
    required this.companyId,
    required this.companyName,
    required this.logoUrl,
    required this.currency,
    required this.primaryHex,
    required this.backgroundHex,
  });

  final String companyId;
  final String companyName;
  final String logoUrl;
  final String currency;
  final String primaryHex;
  final String backgroundHex;

  factory CompanyConfig.fromJson(Map<String, dynamic> json) {
    return CompanyConfig(
      companyId: json['companyId'] as String,
      companyName: json['companyName'] as String,
      logoUrl: json['logoUrl'] as String,
      currency: json['currency'] as String,
      primaryHex: json['theme']['primaryColor'] as String,
      backgroundHex: json['theme']['backgroundColor'] as String,
    );
  }
}
