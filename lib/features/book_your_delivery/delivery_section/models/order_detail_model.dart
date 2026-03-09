class OrderDetailModel {
  String? sId;
  String? userId;
  String? vehicleType;
  String? description;
  String? status;
  PickupLocation? pickupLocation;
  double? totalDistance;
  String? tripuuid;
  SelectedBid? selectedBid;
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
    this.selectedBid,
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

    totalDistance = (json['totalDistance'] as num?)?.toDouble();
    tripuuid = json['tripuuid'];

    selectedBid =
        json['selectedBid'] != null
            ? SelectedBid.fromJson(json['selectedBid'])
            : null;

    if (json['deliveryLocation'] != null) {
      deliveryLocation =
          (json['deliveryLocation'] as List)
              .map((e) => DeliveryLocation.fromJson(e))
              .toList();
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};

    data['_id'] = sId;
    data['userId'] = userId;
    data['vehicleType'] = vehicleType;
    data['description'] = description;
    data['status'] = status;

    if (pickupLocation != null) {
      data['pickupLocation'] = pickupLocation!.toJson();
    }

    if (selectedBid != null) {
      data['selectedBid'] = selectedBid!.toJson();
    }

    data['totalDistance'] = totalDistance;
    data['tripuuid'] = tripuuid;

    if (deliveryLocation != null) {
      data['deliveryLocation'] =
          deliveryLocation!.map((e) => e.toJson()).toList();
    }

    return data;
  }
}

class SelectedBid {
  String? sId;
  String? bidderId;
  String? status;
  String? bidTime;
  double? finalAmount;
  String? currency;
  String? bidderName;
  String? bidderProfilePicture;

  SelectedBid({
    this.sId,
    this.bidderId,
    this.status,
    this.bidTime,
    this.finalAmount,
    this.currency,
    this.bidderName,
    this.bidderProfilePicture,
  });

  SelectedBid.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    bidderId = json['bidderId'];
    status = json['status'];
    bidTime = json['bidTime'];
    finalAmount = json['finalAmount']?.toDouble();
    currency = json['currency'];
    bidderName = json['bidderName'];
    bidderProfilePicture = json['bidderProfilePicture'];
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': sId,
      'bidderId': bidderId,
      'status': status,
      'bidTime': bidTime,
      'finalAmount': finalAmount,
      'currency': currency,
      'bidderName': bidderName,
      'bidderProfilePicture': bidderProfilePicture,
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

  PickupLocation.fromJson(Map<String, dynamic> json) {
    location = json['location'];
    name = json['name'];
    phoneNumber = json['phoneNumber'];
    date = json['date'];
    time = json['time'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    return {
      'location': location,
      'name': name,
      'phoneNumber': phoneNumber,
      'date': date,
      'time': time,
      'status': status,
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

  DeliveryLocation.fromJson(Map<String, dynamic> json) {
    location = json['location'];
    name = json['name'];
    phoneNumber = json['phoneNumber'];
    orderType = json['orderType'];
    approximateWeight = (json['approximateWeight'] as num?)?.toDouble();

    dimensions =
        json['dimensions'] != null
            ? Dimensions.fromJson(json['dimensions'])
            : null;

    productDescription = json['productDescription'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    return {
      'location': location,
      'name': name,
      'phoneNumber': phoneNumber,
      'orderType': orderType,
      'approximateWeight': approximateWeight,
      'dimensions': dimensions?.toJson(),
      'productDescription': productDescription,
      'status': status,
    };
  }
}

class Dimensions {
  double? length;
  double? width;
  double? height;

  Dimensions({this.length, this.width, this.height});

  Dimensions.fromJson(Map<String, dynamic> json) {
    length = (json['length'] as num?)?.toDouble();
    width = (json['width'] as num?)?.toDouble();
    height = (json['height'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    return {'length': length, 'width': width, 'height': height};
  }
}
