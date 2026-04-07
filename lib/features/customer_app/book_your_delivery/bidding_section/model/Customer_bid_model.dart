class CustomerBidModel {
  String? id;
  Driver? driver;
  double? bidAmount;
  String? status;
  DateTime? createdAt;
  List<ReviewModel>? reviews;
  String? currency;

  CustomerBidModel({
    this.id,
    this.driver,
    this.bidAmount,
    this.status,
    this.createdAt,
    this.reviews,
    this.currency,
  });

  factory CustomerBidModel.fromJson(Map<String, dynamic> json) {
    // The JSON might be the full response data {bidder: {...}, reviews: [...]}
    // or it might be just the bidder object itself.
    Map<String, dynamic> bidderData;
    if (json['bidder'] != null && json['bidder'] is Map) {
      bidderData = Map<String, dynamic>.from(json['bidder']);
    } else {
      bidderData = json;
    }

    Driver? driver;
    if (bidderData['bidderId'] != null && bidderData['bidderId'] is Map) {
      driver = Driver.fromJson(
        Map<String, dynamic>.from(bidderData['bidderId']),
      );
    } else if (bidderData['driverId'] != null &&
        bidderData['driverId'] is Map) {
      driver = Driver.fromJson(
        Map<String, dynamic>.from(bidderData['driverId']),
      );
    } else if (bidderData['bidderName'] != null) {
      driver = Driver(
        id: bidderData['bidderId']?.toString(), // Use the String ID if present
        fullName: bidderData['bidderName'],
        personalimage: bidderData['bidderProfilePicture'],
        ratings:
            double.tryParse(bidderData['rating']?.toString() ?? '0') ?? 0.0,
      );
    }

    List<ReviewModel>? reviewsList;
    if (json['reviews'] != null && json['reviews'] is List) {
      reviewsList = List<ReviewModel>.from(
        (json['reviews'] as List).map((x) {
          if (x is Map) {
            return ReviewModel.fromJson(Map<String, dynamic>.from(x));
          }
          return ReviewModel();
        }),
      );
    }

    return CustomerBidModel(
      id: bidderData['_id']?.toString(),
      driver: driver,
      bidAmount: double.tryParse(bidderData['bidAmount']?.toString() ?? '0'),
      status: bidderData['status']?.toString(),
      createdAt:
          bidderData['createdAt'] != null
              ? DateTime.parse(bidderData['createdAt'])
              : (bidderData['bidTime'] != null
                  ? DateTime.parse(bidderData['bidTime'])
                  : null),
      reviews: reviewsList,
      currency: bidderData['currency'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'driverId': driver?.toJson(),
      'bidAmount': bidAmount,
      'status': status,
      'createdAt': createdAt?.toIso8601String(),
      'reviews': reviews?.map((x) => x.toJson()).toList(),
      'currency': currency,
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
  String? totalDeliveries;
  String? experience;
  String? licensePlate;
  String? bio;

  Driver({
    this.id,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.personalimage,
    this.ratings,
    this.totalDeliveries,
    this.experience,
    this.licensePlate,
    this.bio,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['_id']?.toString(),
      fullName: json['fullName']?.toString(),
      email: json['email']?.toString(),
      phoneNumber: json['phoneNumber']?.toString(),
      personalimage:
          (json['profilePicture'] ??
                  json['personalimage'] ??
                  json['profile_picture'])
              ?.toString(),
      ratings:
          double.tryParse(json['rating']?.toString() ?? '0.0') ??
          double.tryParse(json['ratings']?.toString() ?? '0.0') ??
          0.0,
      totalDeliveries:
          json['totalTrips']?.toString() ?? json['totalDeliveries']?.toString(),
      experience: json['experience']?.toString(),
      licensePlate:
          json['plateNumber']?.toString() ??
          json['licensePlate']?.toString() ??
          json['carPlateNumber']?.toString(),
      bio: (json['bio'] ?? json['about'])?.toString(),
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
      'totalDeliveries': totalDeliveries,
      'experience': experience,
      'licensePlate': licensePlate,
      'bio': bio,
    };
  }
}

class ReviewModel {
  String? id;
  String? fullName;
  String? personalimage;
  double? ratings;
  String? comment;
  DateTime? createdAt;

  ReviewModel({
    this.id,
    this.fullName,
    this.personalimage,
    this.ratings,
    this.comment,
    this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic>? createdBy = json['createdBy'];
    return ReviewModel(
      id: json['_id'],
      fullName:
          createdBy?['fullName'] ?? json['fullName'] ?? json['reviewerName'],
      personalimage:
          createdBy?['profilePicture'] ??
          json['personalimage'] ??
          json['reviewerProfilePicture'],
      ratings: json['rating']?.toDouble() ?? json['ratings']?.toDouble() ?? 0.0,
      comment: json['comment'] ?? json['reviewText'],
      createdAt:
          json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'fullName': fullName,
      'personalimage': personalimage,
      'ratings': ratings,
      'comment': comment,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
