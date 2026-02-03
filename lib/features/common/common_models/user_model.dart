class CurrentUserModel {
  String? status;
  String? message;
  CurrentUserData? data;

  CurrentUserModel({this.status, this.message, this.data});

  CurrentUserModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? CurrentUserData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class CurrentUserData {
  String? sId;
  String? fullName;
  String? email;
  String? phoneNumber;
  String? profilePicture;
  String? role;

  CurrentUserData({
    this.sId,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.profilePicture,
    this.role,
  });

  CurrentUserData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    profilePicture = json['profilePicture'];
    role = json['role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['email'] = email;
    data['phoneNumber'] = phoneNumber;
    data['profilePicture'] = profilePicture;
    data['role'] = role;
    return data;
  }
}
