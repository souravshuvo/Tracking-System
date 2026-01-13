class LeaveModel {
  LeaveModel({
    this.totalLeave,
    this.totalLeaveSpent,
    this.totalLeaveRemain,
  });

  LeaveModel.fromJson(dynamic json) {
    totalLeave = json['Total_Leave'];
    totalLeaveSpent = json['Total_Leave_Spent'];
    totalLeaveRemain = json['Total_Leave_Remain'];
  }
  num totalLeave = 0;
  num totalLeaveSpent = 0;
  num totalLeaveRemain = 0;
  LeaveModel copyWith({
    num totalLeave,
    num totalLeaveSpent,
    num totalLeaveRemain,
  }) =>
      LeaveModel(
        totalLeave: totalLeave ?? this.totalLeave,
        totalLeaveSpent: totalLeaveSpent ?? this.totalLeaveSpent,
        totalLeaveRemain: totalLeaveRemain ?? this.totalLeaveRemain,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Total_Leave'] = totalLeave;
    map['Total_Leave_Spent'] = totalLeaveSpent;
    map['Total_Leave_Remain'] = totalLeaveRemain;
    return map;
  }
}

class LeaveType {
  LeaveType({
    this.leaveTypeId,
    this.leaveType,
    this.leaveAvailable,
    this.leaveConsumed,
  });

  LeaveType.fromJson(dynamic json) {
    leaveTypeId = json['leave_type_id'];
    leaveType = json['leave_type'];
    leaveAvailable = json['leave_available'];
    leaveConsumed = json['leave_consumed'];
  }
  num leaveTypeId = 0;
  String leaveType = 'N/A';
  num leaveAvailable = 0;
  num leaveConsumed = 0;
  LeaveType copyWith({
    num leaveTypeId,
    String leaveType,
    num leaveAvailable,
    num leaveConsumed,
  }) =>
      LeaveType(
        leaveTypeId: leaveTypeId ?? this.leaveTypeId,
        leaveType: leaveType ?? this.leaveType,
        leaveAvailable: leaveAvailable ?? this.leaveAvailable,
        leaveConsumed: leaveConsumed ?? this.leaveConsumed,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['leave_type_id'] = leaveTypeId;
    map['leave_type'] = leaveType;
    map['leave_available'] = leaveAvailable;
    map['leave_consumed'] = leaveConsumed;
    return map;
  }
}
