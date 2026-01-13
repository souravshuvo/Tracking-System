class UserModel {
  UserModel({
      this.expiresIn, 
      this.tokenType, 
      this.token, 
      this.refreshToken, 
      this.name, 
      this.email, 
      this.mobile, 
      this.employeeId, 
      this.activeStatus, 
      this.fieldForce, 
      this.offDay, 
      this.workStartTime, 
      this.workEndTime, 
      this.multiPunched, 
      this.company, 
      this.department, 
      this.designation, 
      this.baseStation, 
      this.profilePicture, 
      this.lastPunchedStatus, 
      this.punchFromAnywhere, 
      this.addons,});

  UserModel.fromJson(dynamic json) {
    expiresIn = json['expires_in'];
    tokenType = json['token_type'];
    token = json['token'];
    refreshToken = json['refresh_token'];
    name = json['name'];
    email = json['email'];
    mobile = json['mobile'];
    employeeId = json['employee_id'];
    activeStatus = json['active_status'];
    fieldForce = json['field_force'];
    offDay = json['off_day'];
    workStartTime = json['work_start_time'];
    workEndTime = json['work_end_time'];
    multiPunched = json['multi_punched'];
    company = json['company'];
    department = json['department'];
    designation = json['designation'];
    baseStation = json['baseStation'] != null ? BaseStation.fromJson(json['baseStation']) : null;
    profilePicture = json['profilePicture'];
    lastPunchedStatus = json['lastPunchedStatus'];
    punchFromAnywhere = json['punchFromAnywhere'];
    if (json['addons'] != null) {
      addons = [];
      json['addons'].forEach((v) {
        addons.add(Addons.fromJson(v));
      });
    }
  }
  num expiresIn;
  String tokenType;
  String token;
  String refreshToken;
  String name;
  String email;
  String mobile;
  String employeeId;
  String activeStatus;
  String fieldForce;
  String offDay;
  String workStartTime;
  String workEndTime;
  String multiPunched;
  String company;
  String department;
  String designation;
  BaseStation baseStation;
  String profilePicture;
  String lastPunchedStatus;
  bool punchFromAnywhere;
  List<Addons> addons;
UserModel copyWith({  num expiresIn,
  String tokenType,
  String token,
  String refreshToken,
  String name,
  String email,
  String mobile,
  String employeeId,
  String activeStatus,
  String fieldForce,
  String offDay,
  String workStartTime,
  String workEndTime,
  String multiPunched,
  String company,
  String department,
  String designation,
  BaseStation baseStation,
  String profilePicture,
  String lastPunchedStatus,
  bool punchFromAnywhere,
  List<Addons> addons,
}) => UserModel(  expiresIn: expiresIn ?? this.expiresIn,
  tokenType: tokenType ?? this.tokenType,
  token: token ?? this.token,
  refreshToken: refreshToken ?? this.refreshToken,
  name: name ?? this.name,
  email: email ?? this.email,
  mobile: mobile ?? this.mobile,
  employeeId: employeeId ?? this.employeeId,
  activeStatus: activeStatus ?? this.activeStatus,
  fieldForce: fieldForce ?? this.fieldForce,
  offDay: offDay ?? this.offDay,
  workStartTime: workStartTime ?? this.workStartTime,
  workEndTime: workEndTime ?? this.workEndTime,
  multiPunched: multiPunched ?? this.multiPunched,
  company: company ?? this.company,
  department: department ?? this.department,
  designation: designation ?? this.designation,
  baseStation: baseStation ?? this.baseStation,
  profilePicture: profilePicture ?? this.profilePicture,
  lastPunchedStatus: lastPunchedStatus ?? this.lastPunchedStatus,
  punchFromAnywhere: punchFromAnywhere ?? this.punchFromAnywhere,
  addons: addons ?? this.addons,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['expires_in'] = expiresIn;
    map['token_type'] = tokenType;
    map['token'] = token;
    map['refresh_token'] = refreshToken;
    map['name'] = name;
    map['email'] = email;
    map['mobile'] = mobile;
    map['employee_id'] = employeeId;
    map['active_status'] = activeStatus;
    map['field_force'] = fieldForce;
    map['off_day'] = offDay;
    map['work_start_time'] = workStartTime;
    map['work_end_time'] = workEndTime;
    map['multi_punched'] = multiPunched;
    map['company'] = company;
    map['department'] = department;
    map['designation'] = designation;
    if (baseStation != null) {
      map['baseStation'] = baseStation.toJson();
    }
    map['profilePicture'] = profilePicture;
    map['lastPunchedStatus'] = lastPunchedStatus;
    map['punchFromAnywhere'] = punchFromAnywhere;
    if (addons != null) {
      map['addons'] = addons.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Addons {
  Addons({
      this.name,});

  Addons.fromJson(dynamic json) {
    name = json['name'];
  }
  String name;
Addons copyWith({  String name,
}) => Addons(  name: name ?? this.name,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    return map;
  }

}

class BaseStation {
  BaseStation({
      this.name, 
      this.address,});

  BaseStation.fromJson(dynamic json) {
    name = json['name'];
    address = json['address'];
  }
  String name;
  String address;
BaseStation copyWith({  String name,
  String address,
}) => BaseStation(  name: name ?? this.name,
  address: address ?? this.address,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['address'] = address;
    return map;
  }

}