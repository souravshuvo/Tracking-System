class AttendanceModel {
  AttendanceModel({
      this.date, 
      this.punchedIn, 
      this.punchedOut, 
      this.state, 
      this.duration, 
      this.salary, 
      this.lastPunchedStatus,});

  AttendanceModel.fromJson(dynamic json) {
    date = json['date'];
    punchedIn = json['punched_in'];
    punchedOut = json['punched_out'];
    state = json['state'];
    duration = json['duration'];
    salary = json['salary'];
    lastPunchedStatus = json['lastPunchedStatus'];
  }
  String date;
  String punchedIn;
  String punchedOut;
  String state;
  num duration;
  String salary;
  String lastPunchedStatus;
AttendanceModel copyWith({  String date,
  String punchedIn,
  String punchedOut,
  String state,
  num duration,
  String salary,
  String lastPunchedStatus,
}) => AttendanceModel(  date: date ?? this.date,
  punchedIn: punchedIn ?? this.punchedIn,
  punchedOut: punchedOut ?? this.punchedOut,
  state: state ?? this.state,
  duration: duration ?? this.duration,
  salary: salary ?? this.salary,
  lastPunchedStatus: lastPunchedStatus ?? this.lastPunchedStatus,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = date;
    map['punched_in'] = punchedIn;
    map['punched_out'] = punchedOut;
    map['state'] = state;
    map['duration'] = duration;
    map['salary'] = salary;
    map['lastPunchedStatus'] = lastPunchedStatus;
    return map;
  }

}