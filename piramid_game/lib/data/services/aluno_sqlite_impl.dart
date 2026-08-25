import 'package:sqflite/sqflite.dart';

import '../../core/failure/failure.dart';
import '../../core/typedefs/types_defs.dart';
import '../../core/patterns/result.dart';
import '../../domain/models/aluno_entity.dart';
import 'aluno_database_helper.dart';
import 'aluno_local_storage_interface.dart';

/// Implementação de [IAlunoLocalStorage] usando SQLite (pacote `sqflite`).
///
/// Mantém exatamente o mesmo contrato que a versão anterior baseada em
/// SharedPreferences, então nenhuma outra camada do app (repository,
/// usecases, viewmodels, views) precisou ser alterada — só a peça de
/// persistência foi trocada.
final class AlunoSqliteService implements IAlunoLocalStorage {
  static const String _table = AlunoDatabaseHelper.tableAlunos;

  Future<Database> get _db async => AlunoDatabaseHelper.instance.database;

  @override
  Future<AlunoResult> salvarAluno(Aluno aluno) async {
    try {
      final db = await _db;
      await db.insert(
        _table,
        _toRow(aluno),
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
      return Success(aluno);
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao salvar aluno: $e'));
    }
  }

  @override
  Future<AlunoResult> atualizarAluno(Aluno aluno) async {
    try {
      final db = await _db;
      final count = await db.update(
        _table,
        _toRow(aluno),
        where: 'id = ?',
        whereArgs: [aluno.id],
      );
      if (count == 0) return Error(ApiLocalFailure('Aluno não encontrado.'));
      return Success(aluno);
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao atualizar aluno: $e'));
    }
  }

  @override
  Future<ListAlunoResult> getTodosAlunos() async {
    try {
      final db = await _db;
      final rows = await db.query(_table, orderBy: 'nome COLLATE NOCASE ASC');
      if (rows.isEmpty) return Error(EmptyResultFailure());
      final alunos = rows.map(_fromRow).toList();
      return Success(alunos);
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao buscar alunos: $e'));
    }
  }

  @override
  Future<AlunoResult> getAlunoPorId(String id) async {
    try {
      final db = await _db;
      final rows = await db.query(_table, where: 'id = ?', whereArgs: [id], limit: 1);
      if (rows.isEmpty) return Error(EmptyResultFailure('Aluno não encontrado.'));
      return Success(_fromRow(rows.first));
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao buscar aluno: $e'));
    }
  }

  @override
  Future<AlunoResult> deletarAluno(String id) async {
    try {
      final db = await _db;
      final rows = await db.query(_table, where: 'id = ?', whereArgs: [id], limit: 1);
      if (rows.isEmpty) return Error(ApiLocalFailure('Aluno não encontrado.'));
      final removido = _fromRow(rows.first);
      await db.delete(_table, where: 'id = ?', whereArgs: [id]);
      return Success(removido);
    } catch (e) {
      return Error(ApiLocalFailure('Erro ao deletar aluno: $e'));
    }
  }

  /// Converte a entidade [Aluno] em uma linha (Map) pronta para o sqflite.
  Map<String, Object?> _toRow(Aluno aluno) {
    final c = aluno.criterios;
    return {
      'id': aluno.id,
      'nome': aluno.nome,
      'curso': aluno.curso.name,
      'turmaAno': aluno.turmaAno,
      'apelido': aluno.apelido,
      'dataNascimento': aluno.dataNascimento.toIso8601String(),
      'resenha': c.resenha,
      'presencaVip': c.presencaVip,
      'aura': c.aura,
      'modoParceiro': c.modoParceiro,
      'carisma': c.carisma,
      'humorMilhoes': c.humorMilhoes,
      'energiaGrupo': c.energiaGrupo,
      'criatividadeCaotica': c.criatividadeCaotica,
      'modoAtleta': c.modoAtleta,
      'talentopalco': c.talentopalco,
      'dripEscolar': c.dripEscolar,
      'coracaoDorama': c.coracaoDorama,
      'queridinhoProf': c.queridinhoProf,
      'cerebroTurbo': c.cerebroTurbo,
      'caosControlado': c.caosControlado,
    };
  }

  /// Converte uma linha vinda do SQLite de volta para a entidade [Aluno].
  Aluno _fromRow(Map<String, Object?> row) {
    return Aluno(
      id: row['id'] as String,
      nome: row['nome'] as String,
      curso: Curso.values.byName(row['curso'] as String),
      turmaAno: row['turmaAno'] as int,
      apelido: row['apelido'] as String,
      dataNascimento: DateTime.parse(row['dataNascimento'] as String),
      criterios: CriteriosPopularidade(
        resenha: row['resenha'] as int,
        presencaVip: row['presencaVip'] as int,
        aura: row['aura'] as int,
        modoParceiro: row['modoParceiro'] as int,
        carisma: row['carisma'] as int,
        humorMilhoes: row['humorMilhoes'] as int,
        energiaGrupo: row['energiaGrupo'] as int,
        criatividadeCaotica: row['criatividadeCaotica'] as int,
        modoAtleta: row['modoAtleta'] as int,
        talentopalco: row['talentopalco'] as int,
        dripEscolar: row['dripEscolar'] as int,
        coracaoDorama: row['coracaoDorama'] as int,
        queridinhoProf: row['queridinhoProf'] as int,
        cerebroTurbo: row['cerebroTurbo'] as int,
        caosControlado: row['caosControlado'] as int,
      ),
    );
  }
}
