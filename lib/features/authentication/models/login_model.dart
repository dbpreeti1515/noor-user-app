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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['fullName'] = this.fullName;
    data['email'] = this.email;
    data['phoneNumber'] = this.phoneNumber;
    data['role'] = this.role;
    data['profilePicture'] = this.profilePicture;
    data['isVerified'] = this.isVerified;
    return data;
  }
}
