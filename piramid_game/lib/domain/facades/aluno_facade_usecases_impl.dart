import '../../core/typedefs/types_defs.dart';
import '../usecases/aluno_usecases_interfaces.dart';
import 'aluno_facade_usecases_interface.dart';

final class AlunoFacadeUseCasesImpl implements IAlunoFacadeUseCases {
  final ISalvarAlunoUseCase _salvar;
  final IAtualizarAlunoUseCase _atualizar;
  final IGetTodosAlunosUseCase _getTodos;
  final IGetAlunoPorIdUseCase _getPorId;
  final IDeletarAlunoUseCase _deletar;
  final ICalcularRankingUseCase _ranking;

  AlunoFacadeUseCasesImpl({
    required ISalvarAlunoUseCase salvarAlunoUseCase,
    required IAtualizarAlunoUseCase atualizarAlunoUseCase,
    required IGetTodosAlunosUseCase getTodosAlunosUseCase,
    required IGetAlunoPorIdUseCase getAlunoPorIdUseCase,
    required IDeletarAlunoUseCase deletarAlunoUseCase,
    required ICalcularRankingUseCase calcularRankingUseCase,
  })  : _salvar = salvarAlunoUseCase,
        _atualizar = atualizarAlunoUseCase,
        _getTodos = getTodosAlunosUseCase,
        _getPorId = getAlunoPorIdUseCase,
        _deletar = deletarAlunoUseCase,
        _ranking = calcularRankingUseCase;

  @override Future<AlunoResult> salvarAluno(AlunoParams p) => _salvar(p);
  @override Future<AlunoResult> atualizarAluno(AlunoParams p) => _atualizar(p);
  @override Future<ListAlunoResult> getTodosAlunos(NoParams p) => _getTodos(p);
  @override Future<AlunoResult> getAlunoPorId(AlunoIdParams p) => _getPorId(p);
  @override Future<AlunoResult> deletarAluno(AlunoIdParams p) => _deletar(p);
  @override Future<ListAlunoResult> calcularRanking(NoParams p) => _ranking(p);
}
