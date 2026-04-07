class NotificationModel {
  bool? allNotifications;
  bool? chatNotifications;

  NotificationModel({this.allNotifications, this.chatNotifications});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    allNotifications = json['allNotifications'];
    chatNotifications = json['chatNotifications'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['allNotifications'] = allNotifications;
    data['chatNotifications'] = chatNotifications;
    return data;
  }
}










