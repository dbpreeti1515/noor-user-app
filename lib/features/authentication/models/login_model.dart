class LoginDataModel {
  String? sId;
  String? fullName;
  String? email;
  String? phoneNumber;
  String? role;
  String? profilePicture;
  bool? isVerified;

  LoginDataModel({
    this.sId,
    this.fullName,
    this.email,
    this.phoneNumber,
    this.role,
    this.profilePicture,
    this.isVerified,
  });

  LoginDataModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    role = json['role'];
    profilePicture = json['profilePicture'];
    isVerified = json['isVerified'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['email'] = email;
    data['phoneNumber'] = phoneNumber;
    data['role'] = role;
    data['profilePicture'] = profilePicture;
    data['isVerified'] = isVerified;
    return data;
  }
}
