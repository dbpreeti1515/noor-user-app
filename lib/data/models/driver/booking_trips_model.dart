class BookingTripModel {
  final String? status;
  final List<BookingData> data;
  final Pagination? pagination;
  final String? message;

  BookingTripModel({
    this.status,
    this.data = const [],
    this.pagination,
    this.message,
  });

  factory BookingTripModel.fromJson(Map<String, dynamic> json) =>
      BookingTripModel(
        status: json["status"],
        data:
            json["data"] == null
                ? const []
                : List<BookingData>.from(
                  (json["data"] as List).map((x) => BookingData.fromJson(x)),
                ),
        pagination:
            json["pagination"] == null
                ? null
                : Pagination.fromJson(json["pagination"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "pagination": pagination?.toJson(),
    "message": message,
  };
}

class BookingData {
  final String? id;
  final String? status;
  final PickupLocation? pickupLocation;
  final DateTime? createdAt;
  final String? tripuuid;
  final String? customerName;
  final String? customerProfilePicture;
  final String? customerPhoneNumber;
  final List<DeliveryLocation>? deliveryLocation;

  BookingData({
    this.id,
    this.status,
    this.pickupLocation,
    this.createdAt,
    this.tripuuid,
    this.customerName,
    this.customerProfilePicture,
    this.customerPhoneNumber,
    this.deliveryLocation,
  });

  factory BookingData.fromJson(Map<String, dynamic> json) => BookingData(
    id: json["_id"],
    status: json["status"],
    pickupLocation:
        json["pickupLocation"] == null
            ? null
            : PickupLocation.fromJson(json["pickupLocation"]),
    createdAt:
        json["createdAt"] == null ? null : DateTime.tryParse(json["createdAt"]),
    tripuuid: json["tripuuid"],
    customerName: json["customerName"],
    customerProfilePicture: json["customerProfilePicture"],
    customerPhoneNumber: json["customerPhoneNumber"],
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
    "createdAt": createdAt?.toIso8601String(),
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

class DeliveryLocation {
  final String? location;
  final String? name;
  final String? phoneNumber;
  final String? orderType;
  final int? approximateWeight;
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
        approximateWeight: json["approximateWeight"],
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

class PickupLocation {
  final String? location;
  final String? name;
  final String? phoneNumber;
  final DateTime? date;
  final String? time;

  PickupLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.date,
    this.time,
  });

  factory PickupLocation.fromJson(Map<String, dynamic> json) => PickupLocation(
    location: json["location"],
    name: json["name"],
    phoneNumber: json["phoneNumber"],
    date: json["date"] == null ? null : DateTime.tryParse(json["date"]),
    time: json["time"],
  );

  Map<String, dynamic> toJson() => {
    "location": location,
    "name": name,
    "phoneNumber": phoneNumber,
    "date": date?.toIso8601String(),
    "time": time,
  };
}










