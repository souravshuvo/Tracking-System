class VisitHistoryModel {
  VisitHistoryModel({
      this.ttlWeek, 
      this.history,});

  VisitHistoryModel.fromJson(dynamic json) {
    ttlWeek = json['ttl_week'];
    if (json['history'] != null) {
      history = [];
      json['history'].forEach((v) {
        history.add(History.fromJson(v));
      });
    }
  }
  num ttlWeek;
  List<History> history;
VisitHistoryModel copyWith({  num ttlWeek,
  List<History> history,
}) => VisitHistoryModel(  ttlWeek: ttlWeek ?? this.ttlWeek,
  history: history ?? this.history,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['ttl_week'] = ttlWeek;
    if (history != null) {
      map['history'] = history.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class History {
  History({
      this.customerNumber, 
      this.customerName, 
      this.customerType, 
      this.ttlVisit, 
      this.weekVisitFrequency, 
      this.lastVisit,});

  History.fromJson(dynamic json) {
    customerNumber = json['customer_number'];
    customerName = json['customer_name'];
    customerType = json['customer_type'];
    ttlVisit = json['ttl_visit'];
    weekVisitFrequency = json['weekVisitFrequency'] != null ? json['weekVisitFrequency'].cast<num>() : [];
    lastVisit = json['last_visit'];
  }
  String customerNumber;
  String customerName;
  String customerType;
  num ttlVisit;
  List<num> weekVisitFrequency;
  String lastVisit;
History copyWith({  String customerNumber,
  String customerName,
  String customerType,
  num ttlVisit,
  List<num> weekVisitFrequency,
  String lastVisit,
}) => History(  customerNumber: customerNumber ?? this.customerNumber,
  customerName: customerName ?? this.customerName,
  customerType: customerType ?? this.customerType,
  ttlVisit: ttlVisit ?? this.ttlVisit,
  weekVisitFrequency: weekVisitFrequency ?? this.weekVisitFrequency,
  lastVisit: lastVisit ?? this.lastVisit,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['customer_number'] = customerNumber;
    map['customer_name'] = customerName;
    map['customer_type'] = customerType;
    map['ttl_visit'] = ttlVisit;
    map['weekVisitFrequency'] = weekVisitFrequency;
    map['last_visit'] = lastVisit;
    return map;
  }

}