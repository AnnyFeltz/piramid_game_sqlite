import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

/// Responsável por abrir/criar o banco SQLite local e expor a instância
/// única (singleton) usada pelo [AlunoSqliteService].
///
/// Antes, o app usava SharedPreferences (chave/valor, tudo salvo como uma
/// única String JSON). Agora os dados dos alunos ficam em uma tabela
/// relacional de verdade, com uma coluna por atributo/critério.
class AlunoDatabaseHelper {
  AlunoDatabaseHelper._internal();

  static final AlunoDatabaseHelper instance = AlunoDatabaseHelper._internal();

  static const String _dbName = 'piramid_game.db';
  static const int _dbVersion = 1;
  static const String tableAlunos = 'alunos';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    // Em Android/iOS, getDatabasesPath() já aponta para a pasta correta do
    // sistema. Em desktop (via sqflite_common_ffi), essa função tem uma
    // implementação simplificada que pode variar conforme o diretório de
    // execução — então usamos o path_provider para garantir uma pasta de
    // dados estável (Documentos do usuário) em Windows/Linux/macOS.
    final Directory appDocumentsDir = await getApplicationDocumentsDirectory();
    final dbDir = Directory(join(appDocumentsDir.path, 'piramid_game'));
    if (!await dbDir.exists()) {
      await dbDir.create(recursive: true);
    }
    final path = join(dbDir.path, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableAlunos (
        id TEXT PRIMARY KEY,
        nome TEXT NOT NULL,
        curso TEXT NOT NULL,
        turmaAno INTEGER NOT NULL,
        apelido TEXT NOT NULL,
        dataNascimento TEXT NOT NULL,
        resenha INTEGER NOT NULL DEFAULT 1,
        presencaVip INTEGER NOT NULL DEFAULT 1,
        aura INTEGER NOT NULL DEFAULT 1,
        modoParceiro INTEGER NOT NULL DEFAULT 1,
        carisma INTEGER NOT NULL DEFAULT 1,
        humorMilhoes INTEGER NOT NULL DEFAULT 1,
        energiaGrupo INTEGER NOT NULL DEFAULT 1,
        criatividadeCaotica INTEGER NOT NULL DEFAULT 1,
        modoAtleta INTEGER NOT NULL DEFAULT 1,
        talentopalco INTEGER NOT NULL DEFAULT 1,
        dripEscolar INTEGER NOT NULL DEFAULT 1,
        coracaoDorama INTEGER NOT NULL DEFAULT 1,
        queridinhoProf INTEGER NOT NULL DEFAULT 1,
        cerebroTurbo INTEGER NOT NULL DEFAULT 1,
        caosControlado INTEGER NOT NULL DEFAULT 1
      )
    ''');
  }

  /// Útil em testes ou para forçar reabertura do banco.
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
