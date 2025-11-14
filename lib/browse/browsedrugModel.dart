class BrowesDrugModel {
  Store? store;
  int? status;

  BrowesDrugModel({this.store, this.status});

  BrowesDrugModel.fromJson(Map<String, dynamic> json) {
    store = json['store'] != null ? new Store.fromJson(json['store']) : null;
    status = json['status'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.store != null) {
      data['store'] = this.store!.toJson();
    }
    data['status'] = this.status;
    return data;
  }
}

class Store {
  List<DataDrug>? data;

  Store({this.data});

  Store.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <DataDrug>[];
      json['data'].forEach((v) {
        data!.add(new DataDrug.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataDrug {
  int? id;
  String? scientificName;
  String? commercialName;
  String? manufacturer;
  int? quantity;
  String? expirationDate;
  String? price;
  int? classificationsId;
  int? storeHousesId;
  int? isfavorite;
  String?deleted_at;
  String? createdAt;
  String? updatedAt;

  DataDrug(
      {
        this.id,
        this.scientificName,
        this.commercialName,
        this.manufacturer,
        this.quantity,
        this.expirationDate,
        this.price,
        this.classificationsId,
        this.storeHousesId,
        this.isfavorite,
        this.deleted_at,
        this.createdAt,
        this.updatedAt});

  DataDrug.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    scientificName = json['scientificName'];
    commercialName = json['commercialName'];
    manufacturer = json['manufacturer'];
    quantity = json['quantity'];
    expirationDate = json['expirationDate'];
    price = json['price'];
    classificationsId = json['classifications_Id'];
    storeHousesId = json['store_houses_Id'];
    isfavorite=json['isfavorite'];
    deleted_at=json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['scientificName'] = this.scientificName;
    data['commercialName'] = this.commercialName;
    data['manufacturer'] = this.manufacturer;
    data['quantity'] = this.quantity;
    data['expirationDate'] = this.expirationDate;
    data['price'] = this.price;
    data['classifications_Id'] = this.classificationsId;
    data['store_houses_Id'] = this.storeHousesId;
    data['isfavorite'] = this.isfavorite;
    data['deleted_at']=this.deleted_at;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}