// To parse this JSON data, do
//
//     final tripModel = tripModelFromJson(jsonString);

import 'dart:convert';

TripModel tripModelFromJson(String str) => TripModel.fromJson(json.decode(str));

String tripModelToJson(TripModel data) => json.encode(data.toJson());

class TripModel {
  final String? status;
  final TripData? data;
  final String? message;

  TripModel({this.status, this.data, this.message});

  factory TripModel.fromJson(Map<String, dynamic> json) => TripModel(
    status: json["status"],
    data: json["data"] == null ? null : TripData.fromJson(json["data"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
    "message": message,
  };
}

class TripData {
  final String? userId;
  final Truck? truck;
  final String? description;
  final String? status;
  final List<dynamic>? biddList;
  final dynamic selectedBid;
  final dynamic selectedDriver;
  final PickupLocation? pickupLocation;
  final List<DeliveryLocation>? deliveryLocation;
  final double? totalDistance;
  final int? bidAmount;
  final String? currency;
  final String? id;
  final String? tripuuid;
  final DateTime? closedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  TripData({
    this.userId,
    this.truck,
    this.description,
    this.status,
    this.biddList,
    this.selectedBid,
    this.selectedDriver,
    this.pickupLocation,
    this.deliveryLocation,
    this.totalDistance,
    this.bidAmount,
    this.currency,
    this.id,
    this.tripuuid,
    this.closedAt,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory TripData.fromJson(Map<String, dynamic> json) => TripData(
    userId: json["userId"],
    truck: json["truck"] == null ? null : Truck.fromJson(json["truck"]),
    description: json["description"],
    status: json["status"],
    biddList:
        json["biddList"] == null
            ? []
            : List<dynamic>.from(json["biddList"]!.map((x) => x)),
    selectedBid: json["selectedBid"],
    selectedDriver: json["selectedDriver"],
    pickupLocation:
        json["pickupLocation"] == null
            ? null
            : PickupLocation.fromJson(json["pickupLocation"]),
    deliveryLocation:
        json["deliveryLocation"] == null
            ? []
            : List<DeliveryLocation>.from(
              json["deliveryLocation"]!.map(
                (x) => DeliveryLocation.fromJson(x),
              ),
            ),
    totalDistance: json["totalDistance"]?.toDouble(),
    bidAmount: json["bidAmount"],
    currency: json["currency"],
    id: json["_id"],
    tripuuid: json["tripuuid"],
    closedAt:
        json["closedAt"] == null ? null : DateTime.parse(json["closedAt"]),
    createdAt:
        json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt:
        json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "truck": truck?.toJson(),
    "description": description,
    "status": status,
    "biddList":
        biddList == null ? [] : List<dynamic>.from(biddList!.map((x) => x)),
    "selectedBid": selectedBid,
    "selectedDriver": selectedDriver,
    "pickupLocation": pickupLocation?.toJson(),
    "deliveryLocation":
        deliveryLocation == null
            ? []
            : List<dynamic>.from(deliveryLocation!.map((x) => x.toJson())),
    "totalDistance": totalDistance,
    "bidAmount": bidAmount,
    "currency": currency,
    "_id": id,
    "tripuuid": tripuuid,
    "closedAt": closedAt?.toIso8601String(),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}

class Truck {
  final String? truckTypeId;
  final String? name;
  final String? capacity;
  final String? size;
  final String? image;

  Truck({this.truckTypeId, this.name, this.capacity, this.size, this.image});

  factory Truck.fromJson(Map<String, dynamic> json) => Truck(
    truckTypeId: json["truckTypeId"],
    name: json["name"],
    capacity: json["capacity"],
    size: json["size"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "truckTypeId": truckTypeId,
    "name": name,
    "capacity": capacity,
    "size": size,
    "image": image,
  };
}

class DeliveryLocation {
  final String? location;
  final Coordinates? coordinates;
  final String? name;
  final String? phoneNumber;
  final String? orderType;
  final double? approximateWeight;
  final Dimensions? dimensions;
  final ProductDescription? productDescription;
  final Metadata? metadata;

  DeliveryLocation({
    this.location,
    this.coordinates,
    this.name,
    this.phoneNumber,
    this.orderType,
    this.approximateWeight,
    this.dimensions,
    this.productDescription,
    this.metadata,
  });

  factory DeliveryLocation.fromJson(Map<String, dynamic> json) =>
      DeliveryLocation(
        location: json["location"],
        coordinates:
            json["coordinates"] == null
                ? null
                : Coordinates.fromJson(json["coordinates"]),
        name: json["name"],
        phoneNumber: json["phoneNumber"],
        orderType: json["orderType"],
        approximateWeight: json["approximateWeight"]?.toDouble(),
        dimensions:
            json["dimensions"] == null
                ? null
                : Dimensions.fromJson(json["dimensions"]),
        productDescription:
            json["productDescription"] == null
                ? null
                : ProductDescription.fromJson(json["productDescription"]),
        metadata:
            json["metadata"] == null
                ? null
                : Metadata.fromJson(json["metadata"]),
      );

  Map<String, dynamic> toJson() => {
    "location": location,
    "coordinates": coordinates?.toJson(),
    "name": name,
    "phoneNumber": phoneNumber,
    "orderType": orderType,
    "approximateWeight": approximateWeight,
    "dimensions": dimensions?.toJson(),
    "productDescription": productDescription?.toJson(),
    "metadata": metadata?.toJson(),
  };
}

class Coordinates {
  final String? type;
  final List<double>? coordinates;

  Coordinates({this.type, this.coordinates});

  factory Coordinates.fromJson(Map<String, dynamic> json) => Coordinates(
    type: json["type"],
    coordinates:
        json["coordinates"] == null
            ? []
            : List<double>.from(json["coordinates"]!.map((x) => x?.toDouble())),
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "coordinates":
        coordinates == null
            ? []
            : List<dynamic>.from(coordinates!.map((x) => x)),
  };
}

class Dimensions {
  final int? length;
  final int? width;
  final int? height;

  Dimensions({this.length, this.width, this.height});

  factory Dimensions.fromJson(Map<String, dynamic> json) => Dimensions(
    length: json["length"],
    width: json["width"],
    height: json["height"],
  );

  Map<String, dynamic> toJson() => {
    "length": length,
    "width": width,
    "height": height,
  };
}

class Metadata {
  final String? status;
  final dynamic otpCode;
  final dynamic arrivalTime;
  final List<dynamic>? proofPhotos;

  Metadata({this.status, this.otpCode, this.arrivalTime, this.proofPhotos});

  factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
    status: json["status"],
    otpCode: json["otpCode"],
    arrivalTime: json["arrivalTime"],
    proofPhotos:
        json["proofPhotos"] == null
            ? []
            : List<dynamic>.from(json["proofPhotos"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "otpCode": otpCode,
    "arrivalTime": arrivalTime,
    "proofPhotos":
        proofPhotos == null
            ? []
            : List<dynamic>.from(proofPhotos!.map((x) => x)),
  };
}

class ProductDescription {
  final String? en;
  final String? ar;
  final String? ur;

  ProductDescription({this.en, this.ar, this.ur});

  factory ProductDescription.fromJson(dynamic json) {
    if (json is String) {
      return ProductDescription(en: json);
    }
    if (json is Map<String, dynamic>) {
      return ProductDescription(en: json["en"], ar: json["ar"], ur: json["ur"]);
    }
    return ProductDescription();
  }

  Map<String, dynamic> toJson() => {"en": en, "ar": ar, "ur": ur};
}

class PickupLocation {
  final String? location;
  final Coordinates? coordinates;
  final String? name;
  final String? phoneNumber;
  final DateTime? date;
  final String? time;
  final Metadata? metadata;

  PickupLocation({
    this.location,
    this.coordinates,
    this.name,
    this.phoneNumber,
    this.date,
    this.time,
    this.metadata,
  });

  factory PickupLocation.fromJson(Map<String, dynamic> json) => PickupLocation(
    location: json["location"],
    coordinates:
        json["coordinates"] == null
            ? null
            : Coordinates.fromJson(json["coordinates"]),
    name: json["name"],
    phoneNumber: json["phoneNumber"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    time: json["time"],
    metadata:
        json["metadata"] == null ? null : Metadata.fromJson(json["metadata"]),
  );

  Map<String, dynamic> toJson() => {
    "location": location,
    "coordinates": coordinates?.toJson(),
    "name": name,
    "phoneNumber": phoneNumber,
    "date": date?.toIso8601String(),
    "time": time,
    "metadata": metadata?.toJson(),
  };
}






