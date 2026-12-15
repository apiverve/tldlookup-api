/// Response models for the TLD Lookup API.

/// API Response wrapper.
class TldlookupResponse {
  final String status;
  final dynamic error;
  final TldlookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TldlookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TldlookupResponse.fromJson(Map<String, dynamic> json) => TldlookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TldlookupData.fromJson(json['data']) : null,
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

/// Response data for the TLD Lookup API.

class TldlookupData {
  String? tld;
  bool? found;
  String? type;
  String? organization;
  bool? delegated;
  String? status;

  TldlookupData({
    this.tld,
    this.found,
    this.type,
    this.organization,
    this.delegated,
    this.status,
  });

  factory TldlookupData.fromJson(Map<String, dynamic> json) => TldlookupData(
      tld: json['tld'],
      found: json['found'],
      type: json['type'],
      organization: json['organization'],
      delegated: json['delegated'],
      status: json['status'],
    );
}

class TldlookupRequest {
  String tld;

  TldlookupRequest({
    required this.tld,
  });

  Map<String, dynamic> toJson() => {
      'tld': tld,
    };
}
