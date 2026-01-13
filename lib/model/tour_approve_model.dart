class TourApproveModel {
  TourApproveModel({
      this.id, 
      this.name, 
      this.type, 
      this.date, 
      this.reason,});

  TourApproveModel.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    type = json['type'];
    date = json['date'];
    reason = json['reason'];
  }
  num id;
  String name;
  String type;
  String date;
  String reason;
TourApproveModel copyWith({  num id,
  String name,
  String type,
  String date,
  String reason,
}) => TourApproveModel(  id: id ?? this.id,
  name: name ?? this.name,
  type: type ?? this.type,
  date: date ?? this.date,
  reason: reason ?? this.reason,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['type'] = type;
    map['date'] = date;
    map['reason'] = reason;
    return map;
  }

}