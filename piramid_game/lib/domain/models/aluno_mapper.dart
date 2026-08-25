import 'aluno_entity.dart';

class AlunoMapper {
  static Map<String, dynamic> toMap(Aluno aluno) => {
    'id': aluno.id,
    'nome': aluno.nome,
    'curso': aluno.curso.name,
    'turmaAno': aluno.turmaAno,
    'apelido': aluno.apelido,
    'dataNascimento': aluno.dataNascimento.toIso8601String(),
    'criterios': aluno.criterios.toMap(),
  };

  static Aluno fromMap(Map<String, dynamic> map) => Aluno(
    id: map['id'] as String,
    nome: map['nome'] as String,
    curso: Curso.values.byName(map['curso'] as String),
    turmaAno: map['turmaAno'] as int,
    apelido: map['apelido'] as String,
    dataNascimento: DateTime.parse(map['dataNascimento'] as String),
    criterios: CriteriosPopularidade.fromMap(
      Map<String, dynamic>.from(map['criterios'] as Map),
    ),
  );
}
