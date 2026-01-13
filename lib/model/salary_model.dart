class SalaryModel {
  SalaryModel({
    this.employeeId,
    this.date,
    this.duration,
    this.salary,
  });

  SalaryModel.fromJson(dynamic json) {
    employeeId = json['employee_id'];
    date = json['date'];
    duration = json['duration'];
    salary = json['salary'];
  }
  String employeeId;
  String date;
  num duration;
  num salary;
  SalaryModel copyWith({
    String employeeId,
    String date,
    num duration,
    num salary,
  }) =>
      SalaryModel(
        employeeId: employeeId ?? this.employeeId,
        date: date ?? this.date,
        duration: duration ?? this.duration,
        salary: salary ?? this.salary,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['employee_id'] = employeeId;
    map['date'] = date;
    map['duration'] = duration;
    map['salary'] = salary;
    return map;
  }
}
