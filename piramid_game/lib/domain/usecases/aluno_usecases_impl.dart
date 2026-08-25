import '../../core/typedefs/types_defs.dart';
import '../../core/patterns/result.dart';
import '../../data/repositories/aluno_repository_interface.dart';
import 'aluno_usecases_interfaces.dart';

final class SalvarAlunoUseCaseImpl implements ISalvarAlunoUseCase {
  final IAlunoRepository _repository;
  SalvarAlunoUseCaseImpl({required IAlunoRepository repository})
      : _repository = repository;
  @override
  Future<AlunoResult> call(AlunoParams params) =>
      _repository.salvarAluno(params.aluno);
}

final class AtualizarAlunoUseCaseImpl implements IAtualizarAlunoUseCase {
  final IAlunoRepository _repository;
  AtualizarAlunoUseCaseImpl({required IAlunoRepository repository})
      : _repository = repository;
  @override
  Future<AlunoResult> call(AlunoParams params) =>
      _repository.atualizarAluno(params.aluno);
}

final class GetTodosAlunosUseCaseImpl implements IGetTodosAlunosUseCase {
  final IAlunoRepository _repository;
  GetTodosAlunosUseCaseImpl({required IAlunoRepository repository})
      : _repository = repository;
  @override
  Future<ListAlunoResult> call(NoParams params) =>
      _repository.getTodosAlunos();
}

final class GetAlunoPorIdUseCaseImpl implements IGetAlunoPorIdUseCase {
  final IAlunoRepository _repository;
  GetAlunoPorIdUseCaseImpl({required IAlunoRepository repository})
      : _repository = repository;
  @override
  Future<AlunoResult> call(AlunoIdParams params) =>
      _repository.getAlunoPorId(params.id);
}

final class DeletarAlunoUseCaseImpl implements IDeletarAlunoUseCase {
  final IAlunoRepository _repository;
  DeletarAlunoUseCaseImpl({required IAlunoRepository repository})
      : _repository = repository;
  @override
  Future<AlunoResult> call(AlunoIdParams params) =>
      _repository.deletarAluno(params.id);
}

final class CalcularRankingUseCaseImpl implements ICalcularRankingUseCase {
  final IAlunoRepository _repository;
  CalcularRankingUseCaseImpl({required IAlunoRepository repository})
      : _repository = repository;
  @override
  Future<ListAlunoResult> call(NoParams params) async {
    final result = await _repository.getTodosAlunos();
    return result.fold(
      onSuccess: (alunos) {
        final sorted = List.of(alunos)
          ..sort((a, b) => b.nivelLenda.compareTo(a.nivelLenda));
        return Success(sorted);
      },
      onFailure: (f) => Error(f),
    );
  }
}
