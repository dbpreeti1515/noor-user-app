class ActiveData {
  final String? tripId;
  final String? tripuuid;
  final int? bidAmount;
  final String? currency;
  final DateTime? date;
  final String? time;
  final PickupLocation? pickupLocation;
  final List<DeliveryLocation>? deliveryLocation;
  final double? totalDistance;
  final DateTime? closedAt;
  final bool isWon;
  final String? bidId;

  ActiveData({
    this.tripId,
    this.tripuuid,
    this.bidAmount,
    this.currency,
    this.date,
    this.time,
    this.pickupLocation,
    this.deliveryLocation,
    this.totalDistance,
    this.closedAt,
    this.isWon = false,
    this.bidId,
  });

  ActiveData copyWith({
    String? tripId,
    String? tripuuid,
    int? bidAmount,
    String? currency,
    DateTime? date,
    String? time,
    PickupLocation? pickupLocation,
    List<DeliveryLocation>? deliveryLocation,
    double? totalDistance,
    bool? isWon,
    String? bidId,
  }) {
    return ActiveData(
      tripId: tripId ?? this.tripId,
      tripuuid: tripuuid ?? this.tripuuid,
      bidAmount: bidAmount ?? this.bidAmount,
      currency: currency ?? this.currency,
      date: date ?? this.date,
      time: time ?? this.time,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      deliveryLocation: deliveryLocation ?? this.deliveryLocation,
      totalDistance: totalDistance ?? this.totalDistance,
      closedAt: closedAt ?? closedAt,
      isWon: isWon ?? this.isWon,
      bidId: bidId ?? this.bidId,
    );
  }

  factory ActiveData.fromJson(Map<String, dynamic> json) => ActiveData(
    tripId: json["tripId"] ?? json["_id"],
    tripuuid: json["tripuuid"],
    bidAmount: json["bidAmount"],
    currency: json["currency"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    time: json["time"],
    pickupLocation:
        json["pickupLocation"] == null
            ? null
            : PickupLocation.fromJson(json["pickupLocation"]),
    deliveryLocation:
        json["deliveryLocation"] == null
            ? []
            : List<DeliveryLocation>.from(
              json["deliveryLocation"].map((x) => DeliveryLocation.fromJson(x)),
            ),
    totalDistance: json["totalDistance"]?.toDouble(),
    closedAt:
        json["closedAt"] == null ? null : DateTime.parse(json["closedAt"]),
    isWon: json["isWon"] ?? false,
    bidId: json["bidId"] ?? json["_id"],
  );

  Map<String, dynamic> toJson() => {
    "tripId": tripId,
    "tripuuid": tripuuid,
    "bidAmount": bidAmount,
    "currency": currency,
    "date": date?.toIso8601String(),
    "time": time,
    "pickupLocation": pickupLocation?.toJson(),
    "deliveryLocation":
        deliveryLocation == null
            ? []
            : List<dynamic>.from(deliveryLocation!.map((x) => x.toJson())),
    "totalDistance": totalDistance,
    "closedAt": closedAt?.toIso8601String(),
    "isWon": isWon,
    "bidId": bidId,
  };
}

class PickupLocation {
  final String? location;

  PickupLocation({this.location});

  factory PickupLocation.fromJson(Map<String, dynamic> json) =>
      PickupLocation(location: json["location"]);

  Map<String, dynamic> toJson() => {"location": location};
}

class DeliveryLocation {
  final String? location;

  DeliveryLocation({this.location});

  factory DeliveryLocation.fromJson(Map<String, dynamic> json) =>
      DeliveryLocation(location: json["location"]);

  Map<String, dynamic> toJson() => {"location": location};
}

class Pagination {
  final int? currentPage;
  final int? totalPages;
  final int? totalCount;
  final int? limit;

  Pagination({this.currentPage, this.totalPages, this.totalCount, this.limit});

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
    currentPage: json["currentPage"],
    totalPages: json["totalPages"],
    totalCount: json["totalCount"],
    limit: json["limit"],
  );

  Map<String, dynamic> toJson() => {
    "currentPage": currentPage,
    "totalPages": totalPages,
    "totalCount": totalCount,
    "limit": limit,
  };
}









