import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:tracking_system/model/UserTrail.dart';

class FFTDatabase {
  static final FFTDatabase instance = FFTDatabase._init();

  static Database _database;

  FFTDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database;
    _database = await _initDB('fftlocal.db');
    return _database;
  }

  Future<Database> _initDB(String filePath) async {
    String db_path = await getDatabasesPath();
    final path = join(db_path, filePath);
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    //print("creating tables...");
    final idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    final textType = 'TEXT';
    final textTypeNullable = 'TEXT';
    final boolType = 'BOOLEAN NOT NULL';
    final integerType = 'INTEGER NOT NULL';

    // create complaint table
    db.execute('''CREATE TABLE $tableUserTrail (${UserTrailField.id} $idType, 
  ${UserTrailField.datetime} $textType,
  ${UserTrailField.address} $textType,
  ${UserTrailField.geoLocation} $textType)''');
  }

  // Future closeDB() async {
  //   final db = await instance.database;
  //   await db.close();
  // }
}
