/// Response models for the Property Tax Rates API.

/// API Response wrapper.
class PropertytaxratesResponse {
  final String status;
  final dynamic error;
  final PropertytaxratesData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  PropertytaxratesResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory PropertytaxratesResponse.fromJson(Map<String, dynamic> json) => PropertytaxratesResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? PropertytaxratesData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Property Tax Rates API.

class PropertytaxratesData {
  String? county;
  String? state;
  String? stateCode;
  String? fips;
  num? effectiveTaxRate;
  bool? rateIsLowerBound;
  num? acsYear;
  num? medianTaxesPaid;
  num? medianTaxesWithMortgage;
  num? medianTaxesWithoutMortgage;
  num? medianHomeValue;
  bool? taxesTopCoded;
  bool? homeValueTopCoded;
  num? stateAverageRate;
  num? stateMedianTaxesPaid;
  num? stateMedianHomeValue;
  num? nationalAverageRate;
  num? nationalRank;
  num? nationalPercentile;
  num? countiesRanked;
  num? stateRank;
  num? stateCountiesRanked;

  PropertytaxratesData({
    this.county,
    this.state,
    this.stateCode,
    this.fips,
    this.effectiveTaxRate,
    this.rateIsLowerBound,
    this.acsYear,
    this.medianTaxesPaid,
    this.medianTaxesWithMortgage,
    this.medianTaxesWithoutMortgage,
    this.medianHomeValue,
    this.taxesTopCoded,
    this.homeValueTopCoded,
    this.stateAverageRate,
    this.stateMedianTaxesPaid,
    this.stateMedianHomeValue,
    this.nationalAverageRate,
    this.nationalRank,
    this.nationalPercentile,
    this.countiesRanked,
    this.stateRank,
    this.stateCountiesRanked,
  });

  factory PropertytaxratesData.fromJson(Map<String, dynamic> json) => PropertytaxratesData(
      county: json['county'],
      state: json['state'],
      stateCode: json['stateCode'],
      fips: json['fips'],
      effectiveTaxRate: json['effectiveTaxRate'],
      rateIsLowerBound: json['rateIsLowerBound'],
      acsYear: json['acsYear'],
      medianTaxesPaid: json['medianTaxesPaid'],
      medianTaxesWithMortgage: json['medianTaxesWithMortgage'],
      medianTaxesWithoutMortgage: json['medianTaxesWithoutMortgage'],
      medianHomeValue: json['medianHomeValue'],
      taxesTopCoded: json['taxesTopCoded'],
      homeValueTopCoded: json['homeValueTopCoded'],
      stateAverageRate: json['stateAverageRate'],
      stateMedianTaxesPaid: json['stateMedianTaxesPaid'],
      stateMedianHomeValue: json['stateMedianHomeValue'],
      nationalAverageRate: json['nationalAverageRate'],
      nationalRank: json['nationalRank'],
      nationalPercentile: json['nationalPercentile'],
      countiesRanked: json['countiesRanked'],
      stateRank: json['stateRank'],
      stateCountiesRanked: json['stateCountiesRanked'],
    );
}

class PropertytaxratesRequest {
  String? county;
  String? state;
  String? fips;
  String? zip;

  PropertytaxratesRequest({
    this.county,
    this.state,
    this.fips,
    this.zip,
  });

  Map<String, dynamic> toJson() => {
      if (county != null) 'county': county,
      if (state != null) 'state': state,
      if (fips != null) 'fips': fips,
      if (zip != null) 'zip': zip,
    };
}
