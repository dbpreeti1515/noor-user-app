// class TripChatModel {
//   String? sId;
//   String? message;
//   String? type;
//   String? createdAt;
//   Sender? sender;

//   TripChatModel({
//     this.sId,
//     this.message,
//     this.type,
//     this.createdAt,
//     this.sender,
//   });

//   TripChatModel.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     message = json['message'];
//     type = json['type'];
//     createdAt = json['createdAt'];
//     sender = json['sender'] != null ? Sender.fromJson(json['sender']) : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['message'] = message;
//     data['type'] = type;
//     data['createdAt'] = createdAt;
//     if (sender != null) {
//       data['sender'] = sender!.toJson();
//     }
//     return data;
//   }
// }

// class Sender {
//   String? sId;
//   String? name;
//   String? role;
//   String? profilePicture;

//   Sender({this.sId, this.name, this.role, this.profilePicture});

//   Sender.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     role = json['role'];
//     profilePicture = json['profilePicture'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['name'] = name;
//     data['role'] = role;
//     data['profilePicture'] = profilePicture;
//     return data;
//   }
// }






