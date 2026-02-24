class OrderDetailModel {
  String? sId;
  String? userId;
  String? vehicleType;
  String? description;
  String? status;
  PickupLocation? pickupLocation;
  double? totalDistance;
  String? tripuuid;
  List<DeliveryLocation>? deliveryLocation;

  OrderDetailModel({
    this.sId,
    this.userId,
    this.vehicleType,
    this.description,
    this.status,
    this.pickupLocation,
    this.totalDistance,
    this.tripuuid,
    this.deliveryLocation,
  });

  OrderDetailModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    vehicleType = json['vehicleType'];
    description = json['description'];
    status = json['status'];
    pickupLocation =
        json['pickupLocation'] != null
            ? PickupLocation.fromJson(json['pickupLocation'])
            : null;
    totalDistance = json['totalDistance']?.toDouble();
    tripuuid = json['tripuuid'];
    if (json['deliveryLocation'] != null) {
      deliveryLocation = <DeliveryLocation>[];
      json['deliveryLocation'].forEach((v) {
        deliveryLocation!.add(DeliveryLocation.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['vehicleType'] = vehicleType;
    data['description'] = description;
    data['status'] = status;
    if (pickupLocation != null) {
      data['pickupLocation'] = pickupLocation!.toJson();
    }
    data['totalDistance'] = totalDistance;
    data['tripuuid'] = tripuuid;
    if (deliveryLocation != null) {
      data['deliveryLocation'] =
          deliveryLocation!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PickupLocation {
  String? location;
  String? name;
  String? phoneNumber;
  String? date;
  String? time;

  PickupLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.date,
    this.time,
  });

  PickupLocation.fromJson(Map<String, dynamic> json) {
    location = json['location'];
    name = json['name'];
    phoneNumber = json['phoneNumber'];
    date = json['date'];
    time = json['time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['location'] = location;
    data['name'] = name;
    data['phoneNumber'] = phoneNumber;
    data['date'] = date;
    data['time'] = time;
    return data;
  }
}

class DeliveryLocation {
  String? location;
  String? name;
  String? phoneNumber;
  String? orderType;
  double? approximateWeight;
  String? dimensions;
  String? productDescription;

  DeliveryLocation({
    this.location,
    this.name,
    this.phoneNumber,
    this.orderType,
    this.approximateWeight,
    this.dimensions,
    this.productDescription,
  });

  DeliveryLocation.fromJson(Map<String, dynamic> json) {
    location = json['location'];
    name = json['name'];
    phoneNumber = json['phoneNumber'];
    orderType = json['orderType'];
    approximateWeight = json['approximateWeight']?.toDouble();
    dimensions = json['dimensions'];
    productDescription = json['productDescription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['location'] = location;
    data['name'] = name;
    data['phoneNumber'] = phoneNumber;
    data['orderType'] = orderType;
    data['approximateWeight'] = approximateWeight;
    data['dimensions'] = dimensions;
    data['productDescription'] = productDescription;
    return data;
  }
}
