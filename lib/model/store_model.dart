class Store {
  Store({
      this.type, 
      this.id, 
      this.name, 
      this.status, 
      this.geoLocation,});

  Store.fromJson(dynamic json) {
    type = json['type'];
    id = json['id'];
    name = json['name'];
    status = json['status'];
    geoLocation = json['geo_location'] != null ? GeoLocation.fromJson(json['geo_location']) : null;
  }
  String type;
  num id;
  String name;
  String status;
  GeoLocation geoLocation;
Store copyWith({  String type,
  num id,
  String name,
  String status,
  GeoLocation geoLocation,
}) => Store(  type: type ?? this.type,
  id: id ?? this.id,
  name: name ?? this.name,
  status: status ?? this.status,
  geoLocation: geoLocation ?? this.geoLocation,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['type'] = type;
    map['id'] = id;
    map['name'] = name;
    map['status'] = status;
    if (geoLocation != null) {
      map['geo_location'] = geoLocation.toJson();
    }
    return map;
  }

  bool storeFilterByName(String filter) {
    return name.toString().contains(filter);
  }


}

class GeoLocation {
  GeoLocation({
      this.lat, 
      this.lon,});

  GeoLocation.fromJson(dynamic json) {
    lat = json['lat'];
    lon = json['lon'];
  }
  String lat;
  String lon;
GeoLocation copyWith({  String lat,
  String lon,
}) => GeoLocation(  lat: lat ?? this.lat,
  lon: lon ?? this.lon,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['lat'] = lat;
    map['lon'] = lon;
    return map;
  }

}