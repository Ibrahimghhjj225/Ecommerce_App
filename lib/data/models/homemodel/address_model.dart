class AddressModel {
  int? addressId;
  int? addressUsersid;
  String? addressCity;
  String? addressStreet;
  double? addressLat;
  double? addressLong;

  AddressModel({
    this.addressId,
    this.addressUsersid,
    this.addressCity,
    this.addressStreet,
    this.addressLat,
    this.addressLong,
  });

  AddressModel.fromJson(Map<String, dynamic> json) {
    addressId = json['address_id'];
    addressUsersid = json['address_usersid'];
    addressCity = json['address_city'];
    addressStreet = json['address_street'];
    addressLat = (json['address_lat'] as num?)?.toDouble();
    addressLong = (json['address_long'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    return {
      "address_id": addressId,
      "address_usersid": addressUsersid,
      "address_city": addressCity,
      "address_street": addressStreet,
      "address_lat": addressLat,
      "address_long": addressLong,
    };
  }
}