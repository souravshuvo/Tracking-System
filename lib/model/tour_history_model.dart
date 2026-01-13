class TourHistoryModel {
  TourHistoryModel({
      this.tourType, 
      this.startDate, 
      this.endDate, 
      this.startHour, 
      this.endHour, 
      this.status, 
      this.reason,});

  TourHistoryModel.fromJson(dynamic json) {
    tourType = json['tour_type'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    startHour = json['start_hour'];
    endHour = json['end_hour'];
    status = json['status'];
    reason = json['reason'];
  }
  num tourType;
  String startDate;
  String endDate;
  String startHour;
  String endHour;
  String status;
  String reason;
TourHistoryModel copyWith({  num tourType,
  String startDate,
  String endDate,
  String startHour,
  String endHour,
  String status,
  String reason,
}) => TourHistoryModel(  tourType: tourType ?? this.tourType,
  startDate: startDate ?? this.startDate,
  endDate: endDate ?? this.endDate,
  startHour: startHour ?? this.startHour,
  endHour: endHour ?? this.endHour,
  status: status ?? this.status,
  reason: reason ?? this.reason,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['tour_type'] = tourType;
    map['start_date'] = startDate;
    map['end_date'] = endDate;
    map['start_hour'] = startHour;
    map['end_hour'] = endHour;
    map['status'] = status;
    map['reason'] = reason;
    return map;
  }

}