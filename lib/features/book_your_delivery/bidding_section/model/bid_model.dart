class BidModel {
  String? id;
  Driver? driver;
  double? bidAmount;
  String? status;
  DateTime? createdAt;

  BidModel({this.id, this.driver, this.bidAmount, this.status, this.createdAt});

  factory BidModel.fromJson(Map<String, dynamic> json) {
    return BidModel(
      id: json['_id'],
      driver:
          json['driverId'] != null ? Driver.fromJson(json['driverId']) : null,
      bidAmount: json['bidAmount']?.toDouble(),
      status: json['status'],
      createdAt:
          json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'driverId': driver?.toJson(),
      'bidAmount': bidAmount,
      'status': status,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}

class Driver {
  String? id;
  String? fullName;
  String? email;
  String? phoneNumber;
  String? personalimage;
  double? ratings;

  Driver({
    this.id,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.personalimage,
    this.ratings,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['_id'],
      fullName: json['fullName'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      personalimage: json['personalimage'] ?? json['profilePicture'],
      ratings: json['ratings']?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'personalimage': personalimage,
      'ratings': ratings,
    };
  }
}
