import '../../core/typedefs/types_defs.dart';

abstract interface class IAlunoFacadeUseCases {
  Future<AlunoResult> salvarAluno(AlunoParams params);
  Future<AlunoResult> atualizarAluno(AlunoParams params);
  Future<ListAlunoResult> getTodosAlunos(NoParams params);
  Future<AlunoResult> getAlunoPorId(AlunoIdParams params);
  Future<AlunoResult> deletarAluno(AlunoIdParams params);
  Future<ListAlunoResult> calcularRanking(NoParams params);
}
