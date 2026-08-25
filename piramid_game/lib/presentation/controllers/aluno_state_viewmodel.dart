import '../../domain/models/aluno_entity.dart';
import 'package:signals_flutter/signals_flutter.dart';

class AlunoStateViewmodel {
  final alunos = signal<List<Aluno>>([]);
  final ranking = signal<List<Aluno>>([]);
  final message = signal<String?>(null);
  final isLoading = signal<bool>(false);

  void clearMessage() => message.value = null;
  void setMessage(String msg) => message.value = msg;
}
