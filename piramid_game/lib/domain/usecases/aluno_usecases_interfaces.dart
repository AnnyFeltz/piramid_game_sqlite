import '../../core/patterns/i_usecases.dart';
import '../../core/typedefs/types_defs.dart';

abstract interface class ISalvarAlunoUseCase
    implements IUseCase<AlunoResult, AlunoParams> {}

abstract interface class IAtualizarAlunoUseCase
    implements IUseCase<AlunoResult, AlunoParams> {}

abstract interface class IGetTodosAlunosUseCase
    implements IUseCase<ListAlunoResult, NoParams> {}

abstract interface class IGetAlunoPorIdUseCase
    implements IUseCase<AlunoResult, AlunoIdParams> {}

abstract interface class IDeletarAlunoUseCase
    implements IUseCase<AlunoResult, AlunoIdParams> {}

abstract interface class ICalcularRankingUseCase
    implements IUseCase<ListAlunoResult, NoParams> {}
