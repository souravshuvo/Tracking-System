class NoticeModel {
  NoticeModel({
    this.priority,
    this.title,
    this.description,
    this.link,
  });

  NoticeModel.fromJson(dynamic json) {
    priority = json['priority'];
    title = json['title'];
    description = json['description'];
    link = json['link'];
  }
  String priority;
  String title;
  String description;
  String link;
  NoticeModel copyWith({
    String priority,
    String title,
    String description,
    String link,
  }) =>
      NoticeModel(
        priority: priority ?? this.priority,
        title: title ?? this.title,
        description: description ?? this.description,
        link: link ?? this.link,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['priority'] = priority;
    map['title'] = title;
    map['description'] = description;
    map['link'] = link;
    return map;
  }
}
