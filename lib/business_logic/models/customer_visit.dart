import 'package:mobile_sales_app/business_logic/models/location_data_model.dart';
import 'package:mobile_sales_app/core/constants/app_constants.dart';

class CustomerVisit {
  final String visitId;
  final String customerCode;
  final String customerName;
  final VisitReason reason;
  final String? reasonOther;
  final DateTime markedTime;
  final DateTime markedDate;
  final LocationData? location;
  final bool synced;

  CustomerVisit({
    required this.visitId,
    required this.customerCode,
    required this.customerName,
    required this.reason,
    this.reasonOther,
    required this.markedTime,
    required this.markedDate,
    this.location,
    this.synced = false,
  });

  CustomerVisit copyWith({
    String? visitId,
    String? customerCode,
    String? customerName,
    VisitReason? reason,
    String? reasonOther,
    DateTime? markedTime,
    DateTime? markedDate,
    LocationData? location,
    bool? synced,
  }) {
    return CustomerVisit(
      visitId: visitId ?? this.visitId,
      customerCode: customerCode ?? this.customerCode,
      customerName: customerName ?? this.customerName,
      reason: reason ?? this.reason,
      reasonOther: reasonOther ?? this.reasonOther,
      markedTime: markedTime ?? this.markedTime,
      markedDate: markedDate ?? this.markedDate,
      location: location ?? this.location,
      synced: synced ?? this.synced,
    );
  }

  factory CustomerVisit.fromJson(Map<String, dynamic> json) {
    return CustomerVisit(
      visitId: json['visitId'] ?? '',
      customerCode: json['customerCode'] ?? '',
      customerName: json['customerName'] ?? '',
      reason: VisitReason.values.firstWhere(
        (r) => r.name == json['reason'],
        orElse: () => VisitReason.other,
      ),
      reasonOther: json['reasonOther'],
      markedTime: DateTime.parse(json['markedTime']),
      markedDate: DateTime.parse(json['markedDate']),
      location: json['location'] != null 
          ? LocationData.fromJson(json['location']) 
          : null,
      synced: json['synced'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'visitId': visitId,
      'customerCode': customerCode,
      'customerName': customerName,
      'reason': reason.name,
      'reasonOther': reasonOther,
      'markedTime': markedTime.toIso8601String(),
      'markedDate': markedDate.toIso8601String(),
      'location': location?.toJson(),
      'synced': synced,
    };
  }
}