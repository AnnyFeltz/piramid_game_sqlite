import '../../core/typedefs/types_defs.dart';
import '../../domain/models/aluno_entity.dart';

abstract interface class IAlunoLocalStorage {
  Future<AlunoResult> salvarAluno(Aluno aluno);
  Future<AlunoResult> atualizarAluno(Aluno aluno);
  Future<ListAlunoResult> getTodosAlunos();
  Future<AlunoResult> getAlunoPorId(String id);
  Future<AlunoResult> deletarAluno(String id);
}
