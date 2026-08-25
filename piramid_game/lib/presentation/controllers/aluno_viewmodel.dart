import '../../domain/facades/aluno_facade_usecases_interface.dart';
import '../commands/aluno_commands.dart';
import 'aluno_commands_viewmodel.dart';
import 'aluno_state_viewmodel.dart';

class AlunoViewModel {
  late final AlunoStateViewmodel state;
  late final AlunoCommandsViewmodel commands;

  AlunoViewModel(IAlunoFacadeUseCases facade) {
    state = AlunoStateViewmodel();
    commands = AlunoCommandsViewmodel(
      state: state,
      getTodosCommand: GetTodosAlunosCommand(facade),
      salvarCommand: SalvarAlunoCommand(facade),
      atualizarCommand: AtualizarAlunoCommand(facade),
      deletarCommand: DeletarAlunoCommand(facade),
      rankingCommand: CalcularRankingCommand(facade),
    );
  }
}
