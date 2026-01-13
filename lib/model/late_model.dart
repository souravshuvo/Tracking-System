class LateModel {
  LateModel({
    this.date,
    this.status,
    this.reason,
  });

  LateModel.fromJson(dynamic json) {
    date = json['date'];
    status = json['status'];
    reason = json['reason'];
  }
  String date;
  String status;
  String reason;
  LateModel copyWith({
    String date,
    String status,
    String reason,
  }) =>
      LateModel(
        date: date ?? this.date,
        status: status ?? this.status,
        reason: reason ?? this.reason,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = date;
    map['status'] = status;
    map['reason'] = reason;
    return map;
  }
}
