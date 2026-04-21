class AdminProfileModel {
  String? status;
  Data? data;

  AdminProfileModel({this.status, this.data});

  AdminProfileModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? adminId;
  String? adminName;
  String? adminEmail;
  int? adminPhone;
  String? adminPassword;

  Data(
      {this.adminId,
      this.adminName,
      this.adminEmail,
      this.adminPhone,
      this.adminPassword});

  Data.fromJson(Map<String, dynamic> json) {
    adminId = json['admin_id'];
    adminName = json['admin_name'];
    adminEmail = json['admin_email'];
    adminPhone = json['admin_phone'];
    adminPassword = json['admin_password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['admin_id'] = this.adminId;
    data['admin_name'] = this.adminName;
    data['admin_email'] = this.adminEmail;
    data['admin_phone'] = this.adminPhone;
    data['admin_password'] = this.adminPassword;
    return data;
  }
}