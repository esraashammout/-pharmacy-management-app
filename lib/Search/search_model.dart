class SearchModel {
  List<SearchResults>? searchResults;

  SearchModel({this.searchResults});

  SearchModel.fromJson(Map<String, dynamic> json) {
    if (json['Search Results'] != null) {
      searchResults = <SearchResults>[];
      json['Search Results'].forEach((v) {
        searchResults!.add(new SearchResults.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.searchResults != null) {
      data['Search Results'] =
          this.searchResults!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SearchResults {
  int? id;
  String? scientificName;
  String? commercialName;
  String? manufacturer;
  int? quantity;
  String? expirationDate;
  String? price;
  int? classificationsId;
  int? storeHousesId;
  String? createdAt;
  String? updatedAt;

  SearchResults(
      {this.id,
        this.scientificName,
        this.commercialName,
        this.manufacturer,
        this.quantity,
        this.expirationDate,
        this.price,
        this.classificationsId,
        this.storeHousesId,
        this.createdAt,
        this.updatedAt});

  SearchResults.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    scientificName = json['scientificName'];
    commercialName = json['commercialName'];
    manufacturer = json['manufacturer'];
    quantity = json['quantity'];
    expirationDate = json['expirationDate'];
    price = json['price'];
    classificationsId = json['classifications_Id'];
    storeHousesId = json['store_houses_Id'];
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
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}