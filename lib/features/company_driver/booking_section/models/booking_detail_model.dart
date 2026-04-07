class BookingDetailData {
  final String? id;
  final String? status;
  final PickupLocation? pickupLocation;
  final String? tripuuid;
  final String? customerName;
  final String? customerProfilePicture;
  final String? customerPhoneNumber;
  final List<DeliveryLocation>? deliveryLocation;

  BookingDetailData({
    this.id,
    this.status,
    this.pickupLocation,
    this.tripuuid,
    this.customerName,
    this.customerProfilePicture,
    this.customerPhoneNumber,
    this.deliveryLocation,
  });

  factory BookingDetailData.fromJson(Map<String, dynamic> json) {
    return BookingDetailData(
      id: json["_id"],
      status: json["status"],
      pickupLocation:
          json["pickupLocation"] != null
              ? PickupLocation.fromJson(json["pickupLocation"])
              : null,
      tripuuid: json["tripuuid"],
      customerName: json["customerName"],
      customerProfilePicture: json["customerProfilePicture"],
      customerPhoneNumber: json["customerPhoneNumber"],
      deliveryLocation:
          json["deliveryLocation"] == null
              ? []
              : List<DeliveryLocation>.from(
                json["deliveryLocation"].map(
                  (x) => DeliveryLocation.fromJson(x),
                ),
              ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "status": status,
      "pickupLocation": pickupLocation?.toJson(),
      "tripuuid": tripuuid,
      "customerName": customerName,
      "customerProfilePicture": customerProfilePicture,
      "customerPhoneNumber": customerPhoneNumber,
      "deliveryLocation":
          deliveryLocation == null
              ? []
              : List<dynamic>.from(deliveryLocation!.map((x) => x.toJson())),
    };
  }
}

class DeliveryLocation {
  final String? location;
  final String? name;
  final String? phoneNumber;
  final String? orderType;
  final int? approximateWeight;
  final Dimensions? dimensions;
  final String? productDescription;
  final String? status;
  final List<String> proofPhotos;

  DeliveryLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.orderType,
    this.approximateWeight,
    this.dimensions,
    this.productDescription,
    this.status,
    this.proofPhotos = const [],
  });

  factory DeliveryLocation.fromJson(Map<String, dynamic> json) {
    return DeliveryLocation(
      location: json["location"],
      name: json["name"],
      phoneNumber: json["phoneNumber"],
      orderType: json["orderType"],
      approximateWeight: json["approximateWeight"],
      dimensions:
          json["dimensions"] != null
              ? Dimensions.fromJson(json["dimensions"])
              : null,
      productDescription: json["productDescription"],
      status: json["status"],
      proofPhotos:
          json["proofPhotos"] == null
              ? []
              : List<String>.from(json["proofPhotos"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "location": location,
    "name": name,
    "phoneNumber": phoneNumber,
    "orderType": orderType,
    "approximateWeight": approximateWeight,
    "dimensions": dimensions?.toJson(),
    "productDescription": productDescription,
    "status": status,
    "proofPhotos": proofPhotos,
  };
}

class Dimensions {
  final int? length;
  final int? width;
  final int? height;

  Dimensions({this.length, this.width, this.height});

  factory Dimensions.fromJson(Map<String, dynamic> json) {
    return Dimensions(
      length: json["length"],
      width: json["width"],
      height: json["height"],
    );
  }

  Map<String, dynamic> toJson() {
    return {"length": length, "width": width, "height": height};
  }
}

class PickupLocation {
  final String? location;
  final String? name;
  final String? phoneNumber;
  final DateTime? date;
  final String? time;
  final String? status;
  final List<String> proofPhotos;

  PickupLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.date,
    this.time,
    this.status,
    this.proofPhotos = const [],
  });

  factory PickupLocation.fromJson(Map<String, dynamic> json) {
    return PickupLocation(
      location: json["location"],
      name: json["name"],
      phoneNumber: json["phoneNumber"],
      date: json["date"] != null ? DateTime.tryParse(json["date"]) : null,
      time: json["time"],
      status: json["status"],
      proofPhotos:
          json["proofPhotos"] == null
              ? []
              : List<String>.from(json["proofPhotos"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "location": location,
    "name": name,
    "phoneNumber": phoneNumber,
    "date": date?.toIso8601String(),
    "time": time,
    "status": status,
    "proofPhotos": proofPhotos,
  };
}










