class OrderDetailModel {
  String? id;
  String? userId;
  String? vehicleType;
  String? status;
  PickupLocation? pickupLocation;
  double? totalDistance;
  String? tripuuid;
  SelectedBid? selectedBid;
  List<DeliveryLocation>? deliveryLocation;

  OrderDetailModel({
    this.id,
    this.userId,
    this.vehicleType,
    this.status,
    this.pickupLocation,
    this.totalDistance,
    this.tripuuid,
    this.selectedBid,
    this.deliveryLocation,
  });

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) {
    return OrderDetailModel(
      id: json['_id'],
      userId: json['userId'],
      vehicleType: json['vehicleType'],
      status: json['status'],
      tripuuid: json['tripuuid'],
      totalDistance: (json['totalDistance'] as num?)?.toDouble(),
      pickupLocation:
          json['pickupLocation'] != null
              ? PickupLocation.fromJson(json['pickupLocation'])
              : null,
      selectedBid:
          json['selectedBid'] != null
              ? SelectedBid.fromJson(json['selectedBid'])
              : null,
      deliveryLocation:
          json['deliveryLocation'] != null
              ? List<DeliveryLocation>.from(
                json['deliveryLocation'].map(
                  (x) => DeliveryLocation.fromJson(x),
                ),
              )
              : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "userId": userId,
      "vehicleType": vehicleType,
      "status": status,
      "tripuuid": tripuuid,
      "totalDistance": totalDistance,
      "pickupLocation": pickupLocation?.toJson(),
      "selectedBid": selectedBid?.toJson(),
      "deliveryLocation": deliveryLocation?.map((e) => e.toJson()).toList(),
    };
  }
}

class SelectedBid {
  String? id;
  String? bidderId;
  String? status;
  String? bidTime;
  double? finalAmount;
  String? currency;
  String? bidderName;
  String? bidderProfilePicture;
  String? rating;

  SelectedBid({
    this.id,
    this.bidderId,
    this.status,
    this.bidTime,
    this.finalAmount,
    this.currency,
    this.bidderName,
    this.bidderProfilePicture,
    this.rating,
  });

  factory SelectedBid.fromJson(Map<String, dynamic> json) {
    return SelectedBid(
      id: json['_id'],
      bidderId: json['bidderId'],
      status: json['status'],
      bidTime: json['bidTime'],
      finalAmount: (json['finalAmount'] as num?)?.toDouble(),
      currency: json['currency'],
      bidderName: json['bidderName'],
      bidderProfilePicture: json['bidderProfilePicture'],
      rating: json['rating']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "bidderId": bidderId,
      "status": status,
      "bidTime": bidTime,
      "finalAmount": finalAmount,
      "currency": currency,
      "bidderName": bidderName,
      "bidderProfilePicture": bidderProfilePicture,
      "rating": rating,
    };
  }
}

class PickupLocation {
  String? location;
  String? name;
  String? phoneNumber;
  String? date;
  String? time;
  String? status;

  PickupLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.date,
    this.time,
    this.status,
  });

  factory PickupLocation.fromJson(Map<String, dynamic> json) {
    return PickupLocation(
      location: json['location'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      date: json['date'],
      time: json['time'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "location": location,
      "name": name,
      "phoneNumber": phoneNumber,
      "date": date,
      "time": time,
      "status": status,
    };
  }
}

class DeliveryLocation {
  String? location;
  String? name;
  String? phoneNumber;
  String? orderType;
  double? approximateWeight;
  Dimensions? dimensions;
  String? productDescription;
  String? status;

  DeliveryLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.orderType,
    this.approximateWeight,
    this.dimensions,
    this.productDescription,
    this.status,
  });

  factory DeliveryLocation.fromJson(Map<String, dynamic> json) {
    return DeliveryLocation(
      location: json['location'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      orderType: json['orderType'],
      approximateWeight: (json['approximateWeight'] as num?)?.toDouble(),
      dimensions:
          json['dimensions'] != null
              ? Dimensions.fromJson(json['dimensions'])
              : null,
      productDescription: json['productDescription'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "location": location,
      "name": name,
      "phoneNumber": phoneNumber,
      "orderType": orderType,
      "approximateWeight": approximateWeight,
      "dimensions": dimensions?.toJson(),
      "productDescription": productDescription,
      "status": status,
    };
  }
}

class Dimensions {
  double? length;
  double? width;
  double? height;

  Dimensions({this.length, this.width, this.height});

  factory Dimensions.fromJson(Map<String, dynamic> json) {
    return Dimensions(
      length: (json['length'] as num?)?.toDouble(),
      width: (json['width'] as num?)?.toDouble(),
      height: (json['height'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {"length": length, "width": width, "height": height};
  }
}






