class AssignRoute {
  AssignRoute({
    this.type,
    this.name,
    this.geoLocation,
  });

  AssignRoute.fromJson(dynamic json) {
    type = json['type'];
    name = json['name'];
    if (json['geo_location'] != null) {
      geoLocation = [];
      json['geo_location'].forEach((v) {
        geoLocation.add(GeoLocation.fromJson(v));
      });
    }
  }
  String type;
  String name;
  List<GeoLocation> geoLocation;
  AssignRoute copyWith({
    String type,
    String name,
    List<GeoLocation> geoLocation,
  }) =>
      AssignRoute(
        type: type ?? this.type,
        name: name ?? this.name,
        geoLocation: geoLocation ?? this.geoLocation,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = type;
    map['name'] = name;
    if (geoLocation != null) {
      map['geo_location'] = geoLocation.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class GeoLocation {
  GeoLocation({
    this.lat,
    this.lon,
  });

  GeoLocation.fromJson(dynamic json) {
    lat = json['lat'];
    lon = json['lon'];
  }
  String lat;
  String lon;
  GeoLocation copyWith({
    String lat,
    String lon,
  }) =>
      GeoLocation(
        lat: lat ?? this.lat,
        lon: lon ?? this.lon,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['lat'] = lat;
    map['lon'] = lon;
    return map;
  }
}
