import 'package:desafio_sifat/model/usuario_model.dart';
import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';

class CrudUsuarioHelper {
  final DatabaseHelper instance = DatabaseHelper.instance;

  Future<int> criarUsuario(UsuarioModel usuario) async {
    Database db = await instance.database;
    return await db.insert('usuarios', usuario.toMap());
  }

  Future<List<UsuarioModel>> getAllUsuarios() async {
    Database db = await instance.database;
    List<Map<String, dynamic>> maps = await db.query('usuarios');

    return List.generate(maps.length, (i) {
      return UsuarioModel.fromMap(maps[i]);
    });
  }

  Future<UsuarioModel?> getUsuario(int id) async {
    Database db = await instance.database;
    List<Map<String, dynamic>> maps = await db.query(
      'usuarios',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return UsuarioModel.fromMap(maps.first);
    }
    return null;
  }

  Future<UsuarioModel?> getUsuarioByEmail(String email, String senha) async {
    Database db = await instance.database;
    List<Map<String, dynamic>> maps = await db.query(
      'usuarios',
      where: 'email = ? AND senha = ?',
      whereArgs: [email, senha],
    );

    if (maps.isNotEmpty) {
      return UsuarioModel.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateUsuario(UsuarioModel usuario) async {
    Database db = await instance.database;
    return await db.update(
      'usuarios',
      usuario.toMap(),
      where: 'id = ?',
      whereArgs: [usuario.id],
    );
  }

  Future<int> deleteUsuario(int id) async {
    Database db = await instance.database;
    return await db.delete('usuarios', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteAllUsuarios() async {
    Database db = await instance.database;
    return await db.delete('usuarios');
  }
}
