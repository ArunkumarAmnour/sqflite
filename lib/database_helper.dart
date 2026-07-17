
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), 'Student.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT,
            image TEXT
          )
        ''');
      },
    );
  }

      //  pick image
  Future<void> insertImage(
      {
      required  String name,
      required  String email,
      required  String imagePath

      }) async {

    Database db = await initDatabase();
     await db.insert(
      'users',
      {
        'name': name,
        'email': email,
        'image': imagePath

      },
    );
       Fluttertoast.showToast(
    msg: 'Successful');
   }
        // fetch data
  Future<List<Map<String, dynamic>>> getUsers() async {
    Database db = await database;
    return await db.query('users');
  }
      // delete data
  Future<void> deleteUser(int id) async {
    Database db = await database;
    await db.delete(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
    print("User Deleted");
  }

  Future<void> updateUser({
    required int id,
    required String name,
    required String email,
    required String imagePath,
  }) async {

    Database db = await database;

    await db.update(
      'users',
      {
        'name': name,
        'email': email,
        'image': imagePath,
      },
      where: 'id = ?',
      whereArgs: [id],
    );

    print("User Updated");
  }
}