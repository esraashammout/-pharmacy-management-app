class BrowseModel {
  Browses? browses;
  int? status;

  BrowseModel({this.browses, this.status});

  BrowseModel.fromJson(Map<String, dynamic> json) {
    browses =
    json['browses'] != null ? new Browses.fromJson(json['browses']) : null;
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.browses != null) {
      data['browses'] = this.browses!.toJson();
    }
    data['status'] = this.status;
    return data;
  }
}

class Browses {
  List<DataBrowse>? data;

  Browses({this.data});

  Browses.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <DataBrowse>[];
      json['data'].forEach((v) {
        data!.add(new DataBrowse.fromJson(v));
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

class DataBrowse {
  int? id;
  String? classN;
  String? createdAt;
  String? updatedAt;

  DataBrowse({this.id, this.classN, this.createdAt, this.updatedAt});

  DataBrowse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    classN = json['classN'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['classN'] = this.classN;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}