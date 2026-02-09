import 'package:sqflite/sqflite.dart';
import '../model/tarefas_model.dart';
import 'database_helper.dart';

class CrudTarefasHelper {
  final DatabaseHelper instance = DatabaseHelper.instance;

  Future<int> criarTarefa(TarefasModel tarefa) async {
    Database db = await instance.database;
    var resultado = await db.insert('tarefas', tarefa.toMap());
    return resultado;
  }

  Future<List<TarefasModel>> getAllTarefas(int usuarioId) async {
    Database db = await instance.database;
    List<Map<String, dynamic>> maps = await db.query(
      'tarefas',
      where: 'usuario_id = ?',
      orderBy: 'completo ASC, vencimento ASC',

      whereArgs: [usuarioId],
    );

    return List.generate(maps.length, (i) {
      return TarefasModel.fromMap(maps[i]);
    });
  }

  Future<TarefasModel?> getTarefaId(int id) async {
    Database db = await instance.database;
    List<Map<String, dynamic>> maps = await db.query(
      'tarefas',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return TarefasModel.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateTarefa(TarefasModel tarefa) async {
    Database db = await instance.database;
    return await db.update(
      'tarefas',
      tarefa.toMap(),
      where: 'id = ?',
      whereArgs: [tarefa.id],
    );
  }

  Future<int> marcarTarefaCompleta(int id, bool completo) async {
    Database db = await instance.database;
    return await db.update(
      'tarefas',
      {'completo': completo ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteTarefa(int id) async {
    Database db = await instance.database;
    return await db.delete('tarefas', where: 'id = ?', whereArgs: [id]);
  }
  
}
