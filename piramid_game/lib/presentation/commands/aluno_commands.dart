import '../../core/failure/failure.dart';
import '../../core/patterns/command.dart';
import '../../core/patterns/result.dart';
import '../../core/typedefs/types_defs.dart';
import '../../domain/facades/aluno_facade_usecases_interface.dart';
import '../../domain/models/aluno_entity.dart';

final class GetTodosAlunosCommand
    extends ParameterizedCommand<List<Aluno>, Failure, NoParams> {
  final IAlunoFacadeUseCases _facade;
  GetTodosAlunosCommand(this._facade);

  @override
  Future<ListAlunoResult> execute() =>
      _facade.getTodosAlunos(());
}

final class SalvarAlunoCommand
    extends ParameterizedCommand<Aluno, Failure, AlunoParams> {
  final IAlunoFacadeUseCases _facade;
  SalvarAlunoCommand(this._facade);

  @override
  Future<AlunoResult> execute() async {
    if (parameter == null) return Error(InputFailure('Parâmetro nulo ao salvar aluno.'));
    return _facade.salvarAluno(parameter!);
  }
}

final class AtualizarAlunoCommand
    extends ParameterizedCommand<Aluno, Failure, AlunoParams> {
  final IAlunoFacadeUseCases _facade;
  AtualizarAlunoCommand(this._facade);

  @override
  Future<AlunoResult> execute() async {
    if (parameter == null) return Error(InputFailure('Parâmetro nulo ao atualizar aluno.'));
    return _facade.atualizarAluno(parameter!);
  }
}

final class DeletarAlunoCommand
    extends ParameterizedCommand<Aluno, Failure, AlunoIdParams> {
  final IAlunoFacadeUseCases _facade;
  DeletarAlunoCommand(this._facade);

  @override
  Future<AlunoResult> execute() async {
    if (parameter == null || parameter!.id.isEmpty) {
      return Error(InputFailure('Parâmetro nulo ao deletar aluno.'));
    }
    return _facade.deletarAluno(parameter!);
  }
}

final class CalcularRankingCommand
    extends ParameterizedCommand<List<Aluno>, Failure, NoParams> {
  final IAlunoFacadeUseCases _facade;
  CalcularRankingCommand(this._facade);

  @override
  Future<ListAlunoResult> execute() =>
      _facade.calcularRanking(());
}
