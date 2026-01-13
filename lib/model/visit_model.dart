class VisitModel {
  VisitModel({
      this.punchtime, 
      this.punchedGeoLocation, 
      this.punchStatus,});

  VisitModel.fromJson(dynamic json) {
    punchtime = json['punchtime'];
    punchedGeoLocation = json['punched_geo_location'];
    punchStatus = json['punch_status'];
  }
  String punchtime;
  String punchedGeoLocation;
  String punchStatus;
VisitModel copyWith({  String punchtime,
  String punchedGeoLocation,
  String punchStatus,
}) => VisitModel(  punchtime: punchtime ?? this.punchtime,
  punchedGeoLocation: punchedGeoLocation ?? this.punchedGeoLocation,
  punchStatus: punchStatus ?? this.punchStatus,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['punchtime'] = punchtime;
    map['punched_geo_location'] = punchedGeoLocation;
    map['punch_status'] = punchStatus;
    return map;
  }

}