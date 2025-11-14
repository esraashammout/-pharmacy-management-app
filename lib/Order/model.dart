import 'order_details.dart';

class Order {
  int? storeHousesId;
  List<Medicine>? medicines;

  Order({this.storeHousesId, this.medicines});

  Order.fromJson(Map<String, dynamic> json) {
    storeHousesId = json['store_houses_Id'];
    if (json['medicines'] != null) {
      medicines = <Medicine>[];
      json['medicines'].forEach((v) {
        medicines!.add(new Medicine.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['store_houses_Id'] = this.storeHousesId;
    if (this.medicines != null) {
      data['medicines'] = this.medicines!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}