import '../database/database_helper.dart';
import '../models/user.dart';
import 'user_repository.dart';


class SqliteUserRepository implements UserRepository{


  @override
  Future<List<UserModel>> getUsers() async{


    final db = await DatabaseHelper.database;


    final result = await db.query(
        'users',
        orderBy: 'id DESC'
    );


    return result
        .map((e)=>UserModel.fromMap(e))
        .toList();


  }




  @override
  Future<void> addUser(UserModel user) async {
    final db = await DatabaseHelper.database;

    // Loại bỏ id để SQLite tự động sinh ID (AUTOINCREMENT)
    final userMap = user.toMap();
    userMap.remove('id');

    await db.insert(
      'users',
      userMap,
    );
  }




  @override
  Future<void> updateUser(UserModel user) async{


    final db = await DatabaseHelper.database;


    await db.update(
      'users',
      user.toMap(),
      where:'id=?',
      whereArgs:[user.id],
    );


  }





  @override
  Future<void> deleteUser(int id) async{


    final db = await DatabaseHelper.database;


    await db.delete(
      'users',
      where:'id=?',
      whereArgs:[id],
    );


  }


}