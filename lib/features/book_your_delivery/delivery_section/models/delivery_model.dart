import 'dart:convert';

DeliveryModel deliveryModelFromJson(String str) =>
    DeliveryModel.fromJson(json.decode(str));

String deliveryModelToJson(DeliveryModel data) => json.encode(data.toJson());

class DeliveryModel {
  final String? status;
  final List<Data>? data;
  final Pagination? pagination;
  final String? message;

  DeliveryModel({this.status, this.data, this.pagination, this.message});

  factory DeliveryModel.fromJson(Map<String, dynamic> json) => DeliveryModel(
    status: json["status"],
    data:
        json["data"] == null
            ? []
            : List<Data>.from(json["data"]!.map((x) => Data.fromJson(x))),
    pagination:
        json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data":
        data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "pagination": pagination?.toJson(),
    "message": message,
  };
}

class Data {
  final String? id;
  final String? status;
  final PickupLocation? pickupLocation;
  final List<DeliveryLocation>? deliveryLocation;

  Data({this.id, this.status, this.pickupLocation, this.deliveryLocation});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["_id"],
    status: json["status"],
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
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "status": status,
    "pickupLocation": pickupLocation?.toJson(),
    "deliveryLocation":
        deliveryLocation == null
            ? []
            : List<dynamic>.from(deliveryLocation!.map((x) => x.toJson())),
  };
}

class DeliveryLocation {
  final String? location;
  final String? name;
  final String? phoneNumber;
  final String? status;

  DeliveryLocation({this.location, this.name, this.phoneNumber, this.status});

  factory DeliveryLocation.fromJson(Map<String, dynamic> json) =>
      DeliveryLocation(
        location: json["location"],
        name: json["name"],
        phoneNumber: json["phoneNumber"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "location": location,
    "name": name,
    "phoneNumber": phoneNumber,
    "status": status,
  };
}

class PickupLocation {
  final String? location;
  final String? name;
  final String? phoneNumber;
  final DateTime? date;
  final String? time;
  final String? status;

  PickupLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.date,
    this.time,
    this.status,
  });

  factory PickupLocation.fromJson(Map<String, dynamic> json) => PickupLocation(
    location: json["location"],
    name: json["name"],
    phoneNumber: json["phoneNumber"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    time: json["time"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "location": location,
    "name": name,
    "phoneNumber": phoneNumber,
    "date": date?.toIso8601String(),
    "time": time,
    "status": status,
  };
}

class Pagination {
  final int? currentPage;
  final int? totalPages;
  final int? totalItems;
  final int? itemsPerPage;

  Pagination({
    this.currentPage,
    this.totalPages,
    this.totalItems,
    this.itemsPerPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
    currentPage: json["currentPage"],
    totalPages: json["totalPages"],
    totalItems: json["totalItems"],
    itemsPerPage: json["itemsPerPage"],
  );

  Map<String, dynamic> toJson() => {
    "currentPage": currentPage,
    "totalPages": totalPages,
    "totalItems": totalItems,
    "itemsPerPage": itemsPerPage,
  };
}
