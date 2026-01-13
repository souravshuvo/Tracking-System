class PgpModel {
  PgpModel({
      this.date, 
      this.route, 
      this.targetVisit, 
      this.targetDistance, 
      this.totalVisit, 
      this.totalDistance,});

  PgpModel.fromJson(dynamic json) {
    date = json['date'];
    route = json['route'];
    targetVisit = json['target_visit'];
    targetDistance = json['target_distance'];
    totalVisit = json['total_visit'];
    totalDistance = json['total_distance'];
  }
  String date;
  String route;
  num targetVisit;
  num targetDistance;
  num totalVisit;
  String totalDistance;
PgpModel copyWith({  String date,
  String route,
  num targetVisit,
  num targetDistance,
  num totalVisit,
  String totalDistance,
}) => PgpModel(  date: date ?? this.date,
  route: route ?? this.route,
  targetVisit: targetVisit ?? this.targetVisit,
  targetDistance: targetDistance ?? this.targetDistance,
  totalVisit: totalVisit ?? this.totalVisit,
  totalDistance: totalDistance ?? this.totalDistance,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = date;
    map['route'] = route;
    map['target_visit'] = targetVisit;
    map['target_distance'] = targetDistance;
    map['total_visit'] = totalVisit;
    map['total_distance'] = totalDistance;
    return map;
  }

}