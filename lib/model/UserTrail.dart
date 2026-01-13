import 'package:tracking_system/db/database.dart';

String tableUserTrail = "user_trail";

class UserTrailField {
  static final String id = '_id';
  static final String datetime = 'date_time';
  static final String address = 'address';
  static final String geoLocation = 'geo_location';
}

class UserTrail {
  UserTrail({
    String datetime,
    String address,
    String geoLocation,
  }) {
    _datetime = datetime;
    _address = address;
    _geoLocation = geoLocation;
  }

  UserTrail.fromJson(dynamic json) {
    _datetime = json['date_time'];
    _address = json['address'];
    _geoLocation = json['geo_location'];
  }
  String _address;
  String _datetime;
  String _geoLocation;
  UserTrail copyWith({
    String datetime,
    String address,
    String geoLocation,
  }) =>
      UserTrail(
        datetime: datetime ?? _datetime,
        address: address ?? _address,
        geoLocation: geoLocation ?? _geoLocation,
      );
  String get datetime => _datetime;
  String get address => _address;
  String get geoLocation => _geoLocation;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date_time'] = _datetime;
    map['address'] = _address;
    map['geo_location'] = _geoLocation;
    return map;
  }


  @override
  String toString() {
    return 'UserTrail{_address: $_address, _datetime: $_datetime, _geoLocation: $_geoLocation}';
  }

  static Future<int> create(UserTrail data) async {
    final db = await FFTDatabase.instance.database;
    final int id = await db.insert(tableUserTrail, data.toJson());

    return id;
  }

  static Future<List<UserTrail>> getData() async {
    List<UserTrail> data = [];
    final db = await FFTDatabase.instance.database;
    final orderBy = '_id ASC';
    final result = await db.query(tableUserTrail, orderBy: orderBy);
    data = result.map((json) => UserTrail.fromJson(json)).toList();

    return data;
  }

  static delete(int id) async {
    final db = await FFTDatabase.instance.database;
    db.delete(tableUserTrail, where: '_id=$id');

  }

  static Future<UserTrail> last() async {
    final db = await FFTDatabase.instance.database;
    final orderBy = '_id DESC';
    final result = await db.query(tableUserTrail, orderBy: orderBy, limit: 1);

    if (result.isNotEmpty) {
      return UserTrail.fromJson(result[0]);
    }
    return null;
  }

  static clear() async {
    final db = await FFTDatabase.instance.database;
    db.delete(tableUserTrail);

  }
}
