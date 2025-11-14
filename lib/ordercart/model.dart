class PhermacyOrderModel {
  String? message;

  PhermacyOrderModel({this.message});

  PhermacyOrderModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    return data;
  }
}