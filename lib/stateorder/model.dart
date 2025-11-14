class StoreOrderModel {
  List<OrdersOur>? ordersss;

  StoreOrderModel({this.ordersss});

  StoreOrderModel.fromJson(Map<String, dynamic> json) {
    if (json['orders'] != null) {
      ordersss = <OrdersOur>[];
      json['orders'].forEach((v) {
        ordersss!.add(new OrdersOur.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.ordersss != null) {
      data['orders'] = this.ordersss!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OrdersOur {
  int? id;
  String? hestoryOrder;
  String? statusOrder;
  String? statusPaid;
  int? usersId;
  int? storeHousesId;
  String? createdAt;
  String? updatedAt;
  List<Basket>? basket;

  OrdersOur(
      {this.id,
        this.hestoryOrder,
        this.statusOrder,
        this.statusPaid,
        this.usersId,
        this.storeHousesId,
        this.createdAt,
        this.updatedAt,
        this.basket});

  OrdersOur.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    hestoryOrder = json['hestoryOrder'];
    statusOrder = json['status_order'];
    statusPaid = json['status_paid'];
    usersId = json['users_Id'];
    storeHousesId = json['store_houses_Id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['basket'] != null) {
      basket = <Basket>[];
      json['basket'].forEach((v) {
        basket!.add(new Basket.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['hestoryOrder'] = this.hestoryOrder;
    data['status_order'] = this.statusOrder;
    data['status_paid'] = this.statusPaid;
    data['users_Id'] = this.usersId;
    data['store_houses_Id'] = this.storeHousesId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.basket != null) {
      data['basket'] = this.basket!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Basket {
  int? id;
  int? drugQuan;
  int? ordersId;
  int? drugsId;
  String? createdAt;
  String? updatedAt;

  Basket(
      {this.id,
        this.drugQuan,
        this.ordersId,
        this.drugsId,
        this.createdAt,
        this.updatedAt});

  Basket.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    drugQuan = json['drugQuan'];
    ordersId = json['orders_Id'];
    drugsId = json['drugs_Id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['drugQuan'] = this.drugQuan;
    data['orders_Id'] = this.ordersId;
    data['drugs_Id'] = this.drugsId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}