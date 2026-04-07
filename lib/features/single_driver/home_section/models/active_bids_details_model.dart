class ActiveBidDetailsData {
  final String? id;
  final String? truck;
  final String? description;
  final PickupLocation? pickupLocation;
  final double? totalDistance;
  final int? bidAmount;
  final String? currency;
  final DateTime? closedAt;
  final DateTime? createdAt;
  final String? tripuuid;
  final List<DeliveryLocation>? deliveryLocation;

  ActiveBidDetailsData({
    this.id,
    this.truck,
    this.description,
    this.pickupLocation,
    this.totalDistance,
    this.bidAmount,
    this.currency,
    this.closedAt,
    this.createdAt,
    this.tripuuid,
    this.deliveryLocation,
  });

  ActiveBidDetailsData copyWith({
    String? id,
    String? truck,
    String? description,
    PickupLocation? pickupLocation,
    double? totalDistance,
    int? bidAmount,
    String? currency,
    DateTime? closedAt,
    DateTime? createdAt,
    String? tripuuid,
    List<DeliveryLocation>? deliveryLocation,
  }) {
    return ActiveBidDetailsData(
      id: id ?? this.id,
      truck: truck ?? this.truck,
      description: description ?? this.description,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      totalDistance: totalDistance ?? this.totalDistance,
      bidAmount: bidAmount ?? this.bidAmount,
      currency: currency ?? this.currency,
      closedAt: closedAt ?? this.closedAt,
      createdAt: createdAt ?? this.createdAt,
      tripuuid: tripuuid ?? this.tripuuid,
      deliveryLocation: deliveryLocation ?? this.deliveryLocation,
    );
  }

  factory ActiveBidDetailsData.fromJson(
    Map<String, dynamic> json,
  ) => ActiveBidDetailsData(
    id: json["tripId"] ?? json["_id"],
    truck: json["truck"],
    description: json["description"],
    pickupLocation:
        json["pickupLocation"] == null
            ? null
            : PickupLocation.fromJson(json["pickupLocation"]),
    totalDistance: json["totalDistance"]?.toDouble(),
    bidAmount: json["bidAmount"],
    currency: json["currency"],
    closedAt:
        json["closedAt"] == null ? null : DateTime.parse(json["closedAt"]),
    createdAt:
        json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    tripuuid: json["tripuuid"],
    deliveryLocation:
        json["deliveryLocation"] == null
            ? []
            : List<DeliveryLocation>.from(
              json["deliveryLocation"].map((x) => DeliveryLocation.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "truck": truck,
    "description": description,
    "pickupLocation": pickupLocation?.toJson(),
    "totalDistance": totalDistance,
    "bidAmount": bidAmount,
    "currency": currency,
    "closedAt": closedAt?.toIso8601String(),
    "createdAt": createdAt?.toIso8601String(),
    "tripuuid": tripuuid,
    "deliveryLocation":
        deliveryLocation == null
            ? []
            : List<dynamic>.from(deliveryLocation!.map((x) => x.toJson())),
  };
}

class PickupLocation {
  final String? location;
  final DateTime? date;
  final String? time;

  PickupLocation({this.location, this.date, this.time});

  factory PickupLocation.fromJson(Map<String, dynamic> json) => PickupLocation(
    location: json["location"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    time: json["time"],
  );

  Map<String, dynamic> toJson() => {
    "location": location,
    "date": date?.toIso8601String(),
    "time": time,
  };
}

class DeliveryLocation {
  final String? location;
  final String? name;
  final String? phoneNumber;
  final String? orderType;
  final double? approximateWeight;
  final Dimensions? dimensions;
  final String? productDescription;

  DeliveryLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.orderType,
    this.approximateWeight,
    this.dimensions,
    this.productDescription,
  });

  factory DeliveryLocation.fromJson(Map<String, dynamic> json) =>
      DeliveryLocation(
        location: json["location"],
        name: json["name"],
        phoneNumber: json["phoneNumber"],
        orderType: json["orderType"],
        approximateWeight: json["approximateWeight"]?.toDouble(),
        dimensions:
            json["dimensions"] == null
                ? null
                : Dimensions.fromJson(json["dimensions"]),
        productDescription: json["productDescription"],
      );

  Map<String, dynamic> toJson() => {
    "location": location,
    "name": name,
    "phoneNumber": phoneNumber,
    "orderType": orderType,
    "approximateWeight": approximateWeight,
    "dimensions": dimensions?.toJson(),
    "productDescription": productDescription,
  };
}

class Dimensions {
  final double? length;
  final double? width;
  final double? height;

  Dimensions({this.length, this.width, this.height});

  factory Dimensions.fromJson(Map<String, dynamic> json) => Dimensions(
    length: json["length"]?.toDouble(),
    width: json["width"]?.toDouble(),
    height: json["height"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "length": length,
    "width": width,
    "height": height,
  };
}









