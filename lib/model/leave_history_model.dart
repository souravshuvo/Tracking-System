class LeaveHistoryModel {
  LeaveHistoryModel({
    this.leaveType,
    this.startDate,
    this.endDate,
    this.status,
    this.reason,
  });

  LeaveHistoryModel.fromJson(dynamic json) {
    leaveType = json['leave_type'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    status = json['status'];
    reason = json['reason'];
  }
  String leaveType;
  String startDate;
  String endDate;
  String status;
  String reason;
  LeaveHistoryModel copyWith({
    String leaveType,
    String startDate,
    String endDate,
    String status,
    String reason,
  }) =>
      LeaveHistoryModel(
        leaveType: leaveType ?? this.leaveType,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        status: status ?? this.status,
        reason: reason ?? this.reason,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['leave_type'] = leaveType;
    map['start_date'] = startDate;
    map['end_date'] = endDate;
    map['status'] = status;
    map['reason'] = reason;
    return map;
  }
}
