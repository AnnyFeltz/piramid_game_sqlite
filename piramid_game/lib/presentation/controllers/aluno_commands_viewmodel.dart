import '../../core/failure/failure.dart';
import '../../core/patterns/command.dart';
import '../../domain/models/aluno_entity.dart';
import '../commands/aluno_commands.dart';
import 'aluno_state_viewmodel.dart';
import 'package:signals_flutter/signals_flutter.dart';

class AlunoCommandsViewmodel {
  final AlunoStateViewmodel state;
  final GetTodosAlunosCommand _getTodos;
  final SalvarAlunoCommand _salvar;
  final AtualizarAlunoCommand _atualizar;
  final DeletarAlunoCommand _deletar;
  final CalcularRankingCommand _ranking;

  Aluno? _alunoSendoDeletado;

  AlunoCommandsViewmodel({
    required this.state,
    required GetTodosAlunosCommand getTodosCommand,
    required SalvarAlunoCommand salvarCommand,
    required AtualizarAlunoCommand atualizarCommand,
    required DeletarAlunoCommand deletarCommand,
    required CalcularRankingCommand rankingCommand,
  })  : _getTodos = getTodosCommand,
        _salvar = salvarCommand,
        _atualizar = atualizarCommand,
        _deletar = deletarCommand,
        _ranking = rankingCommand {
    _observeGetTodos();
    _observeSalvar();
    _observeAtualizar();
    _observeDeletar();
    _observeRanking();
  }

  GetTodosAlunosCommand get getTodosCommand => _getTodos;
  SalvarAlunoCommand get salvarCommand => _salvar;
  AtualizarAlunoCommand get atualizarCommand => _atualizar;
  DeletarAlunoCommand get deletarCommand => _deletar;
  CalcularRankingCommand get rankingCommand => _ranking;

  void _observeCommand<T>(
    Command<T, Failure> command, {
    required void Function(T data) onSuccess,
    void Function(Failure err)? onFailure,
  }) {
    effect(() {
      if (command.isExecuting.value) return;
      final result = command.result.value;
      if (result == null) return;
      result.fold(
        onSuccess: (data) {
          state.clearMessage();
          onSuccess(data);
          command.clear();
        },
        onFailure: (err) {
          state.setMessage(err.msg);
          if (onFailure != null) onFailure(err);
          command.clear();
        },
      );
    });
  }

  void _observeGetTodos() => _observeCommand<List<Aluno>>(
        _getTodos,
        onSuccess: (alunos) => state.alunos.value = alunos,
        onFailure: (_) => state.alunos.value = [],
      );

  void _observeSalvar() => _observeCommand<Aluno>(
        _salvar,
        onSuccess: (novo) {
          state.alunos.value = [...state.alunos.value, novo];
        },
      );

  void _observeAtualizar() => _observeCommand<Aluno>(
        _atualizar,
        onSuccess: (atualizado) {
          final list = List<Aluno>.from(state.alunos.value);
          final idx = list.indexWhere((a) => a.id == atualizado.id);
          if (idx != -1) list[idx] = atualizado;
          state.alunos.value = list;
        },
      );

  void _observeDeletar() => _observeCommand<Aluno>(
        _deletar,
        onSuccess: (_) {
          if (_alunoSendoDeletado != null) {
            state.alunos.value = state.alunos.value
                .where((a) => a.id != _alunoSendoDeletado!.id)
                .toList();
            _alunoSendoDeletado = null;
          }
        },
      );

  void _observeRanking() => _observeCommand<List<Aluno>>(
        _ranking,
        onSuccess: (ranked) => state.ranking.value = ranked,
      );

  Future<void> carregarAlunos() async {
    await _getTodos.executeWith(());
  }

  Future<void> salvarAluno(Aluno aluno) async {
    await _salvar.executeWith((aluno: aluno));
  }

  Future<void> atualizarAluno(Aluno aluno) async {
    await _atualizar.executeWith((aluno: aluno));
  }

  Future<void> deletarAluno(Aluno aluno) async {
    _alunoSendoDeletado = aluno;
    await _deletar.executeWith((id: aluno.id));
  }

  Future<void> carregarRanking() async {
    await _ranking.executeWith(());
  }
}
