class PunchHistory {
  PunchHistory({
    this.date,
    this.inTime,
    this.outTime,
    this.workingHour,
    this.status,
  });

  PunchHistory.fromJson(dynamic json) {
    date = json['date'];
    inTime = json['in_time'];
    outTime = json['out_time'];
    workingHour = json['working_hour'];
    status = json['status'];
  }
  String date;
  String inTime;
  String outTime;
  String workingHour;
  String status;
  PunchHistory copyWith({
    String date,
    String inTime,
    String outTime,
    String workingHour,
    String status,
  }) =>
      PunchHistory(
        date: date ?? this.date,
        inTime: inTime ?? this.inTime,
        outTime: outTime ?? this.outTime,
        workingHour: workingHour ?? this.workingHour,
        status: status ?? this.status,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = date;
    map['in_time'] = inTime;
    map['out_time'] = outTime;
    map['working_hour'] = workingHour;
    map['status'] = status;
    return map;
  }
}
