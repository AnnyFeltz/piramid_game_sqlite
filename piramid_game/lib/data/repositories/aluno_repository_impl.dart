import '../../core/typedefs/types_defs.dart';
import '../../domain/models/aluno_entity.dart';
import '../services/aluno_local_storage_interface.dart';
import 'aluno_repository_interface.dart';

final class AlunoRepositoryImpl implements IAlunoRepository {
  final IAlunoLocalStorage _localStorage;

  AlunoRepositoryImpl({required IAlunoLocalStorage localStorage})
      : _localStorage = localStorage;

  @override Future<AlunoResult> salvarAluno(Aluno aluno) =>
      _localStorage.salvarAluno(aluno);

  @override Future<AlunoResult> atualizarAluno(Aluno aluno) =>
      _localStorage.atualizarAluno(aluno);

  @override Future<ListAlunoResult> getTodosAlunos() =>
      _localStorage.getTodosAlunos();

  @override Future<AlunoResult> getAlunoPorId(String id) =>
      _localStorage.getAlunoPorId(id);

  @override Future<AlunoResult> deletarAluno(String id) =>
      _localStorage.deletarAluno(id);
}
