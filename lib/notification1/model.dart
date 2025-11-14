class NotyDrugModel {
  List<NotificationData>? notification;

  NotyDrugModel({this.notification});

  NotyDrugModel.fromJson(Map<String, dynamic> json) {
    if (json['Notification'] != null) {
      notification = <NotificationData>[];
      json['Notification'].forEach((v) {
        notification!.add(new NotificationData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.notification != null) {
      data['Notification'] = this.notification!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NotificationData {
  int? id;
  int? usersId;
  int? storeHouseId;
  String? title;
  String? body;
  String? createdAt;
  String? updatedAt;

  NotificationData(
      {this.id,
        this.usersId,
        this.storeHouseId,
        this.title,
        this.body,
        this.createdAt,
        this.updatedAt});

  NotificationData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    usersId = json['users_Id'];
    storeHouseId = json['store_house_Id'];
    title = json['title'];
    body = json['body'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['users_Id'] = this.usersId;
    data['store_house_Id'] = this.storeHouseId;
    data['title'] = this.title;
    data['body'] = this.body;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}