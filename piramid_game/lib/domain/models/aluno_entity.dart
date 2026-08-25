import 'package:equatable/equatable.dart';

enum Curso {
  info,
  mec,
  mamb,
  prod,
  tads,
  tga;

  String get displayName {
    switch (this) {
      case Curso.info: return 'INFO';
      case Curso.mec:  return 'MEC';
      case Curso.mamb: return 'MAMB';
      case Curso.prod: return 'PROD';
      case Curso.tads: return 'TADS';
      case Curso.tga:  return 'TGA';
    }
  }
}

class CriteriosPopularidade extends Equatable {
  final int resenha;
  final int presencaVip;
  final int aura;
  final int modoParceiro;
  final int carisma;
  final int humorMilhoes;
  final int energiaGrupo;
  final int criatividadeCaotica;
  final int modoAtleta;
  final int talentopalco;
  final int dripEscolar;
  final int coracaoDorama;
  final int queridinhoProf;
  final int cerebroTurbo;
  final int caosControlado;

  const CriteriosPopularidade({
    this.resenha = 1,
    this.presencaVip = 1,
    this.aura = 1,
    this.modoParceiro = 1,
    this.carisma = 1,
    this.humorMilhoes = 1,
    this.energiaGrupo = 1,
    this.criatividadeCaotica = 1,
    this.modoAtleta = 1,
    this.talentopalco = 1,
    this.dripEscolar = 1,
    this.coracaoDorama = 1,
    this.queridinhoProf = 1,
    this.cerebroTurbo = 1,
    this.caosControlado = 1,
  });

  int get nivelLenda =>
      resenha + presencaVip + aura + modoParceiro + carisma +
      humorMilhoes + energiaGrupo + criatividadeCaotica + modoAtleta +
      talentopalco + dripEscolar + coracaoDorama + queridinhoProf +
      cerebroTurbo + caosControlado;

  CriteriosPopularidade copyWith({
    int? resenha, int? presencaVip, int? aura, int? modoParceiro,
    int? carisma, int? humorMilhoes, int? energiaGrupo,
    int? criatividadeCaotica, int? modoAtleta, int? talentopalco,
    int? dripEscolar, int? coracaoDorama, int? queridinhoProf,
    int? cerebroTurbo, int? caosControlado,
  }) {
    return CriteriosPopularidade(
      resenha: resenha ?? this.resenha,
      presencaVip: presencaVip ?? this.presencaVip,
      aura: aura ?? this.aura,
      modoParceiro: modoParceiro ?? this.modoParceiro,
      carisma: carisma ?? this.carisma,
      humorMilhoes: humorMilhoes ?? this.humorMilhoes,
      energiaGrupo: energiaGrupo ?? this.energiaGrupo,
      criatividadeCaotica: criatividadeCaotica ?? this.criatividadeCaotica,
      modoAtleta: modoAtleta ?? this.modoAtleta,
      talentopalco: talentopalco ?? this.talentopalco,
      dripEscolar: dripEscolar ?? this.dripEscolar,
      coracaoDorama: coracaoDorama ?? this.coracaoDorama,
      queridinhoProf: queridinhoProf ?? this.queridinhoProf,
      cerebroTurbo: cerebroTurbo ?? this.cerebroTurbo,
      caosControlado: caosControlado ?? this.caosControlado,
    );
  }

  Map<String, dynamic> toMap() => {
    'resenha': resenha, 'presencaVip': presencaVip, 'aura': aura,
    'modoParceiro': modoParceiro, 'carisma': carisma,
    'humorMilhoes': humorMilhoes, 'energiaGrupo': energiaGrupo,
    'criatividadeCaotica': criatividadeCaotica, 'modoAtleta': modoAtleta,
    'talentopalco': talentopalco, 'dripEscolar': dripEscolar,
    'coracaoDorama': coracaoDorama, 'queridinhoProf': queridinhoProf,
    'cerebroTurbo': cerebroTurbo, 'caosControlado': caosControlado,
  };

  factory CriteriosPopularidade.fromMap(Map<String, dynamic> map) =>
      CriteriosPopularidade(
        resenha: map['resenha'] as int? ?? 1,
        presencaVip: map['presencaVip'] as int? ?? 1,
        aura: map['aura'] as int? ?? 1,
        modoParceiro: map['modoParceiro'] as int? ?? 1,
        carisma: map['carisma'] as int? ?? 1,
        humorMilhoes: map['humorMilhoes'] as int? ?? 1,
        energiaGrupo: map['energiaGrupo'] as int? ?? 1,
        criatividadeCaotica: map['criatividadeCaotica'] as int? ?? 1,
        modoAtleta: map['modoAtleta'] as int? ?? 1,
        talentopalco: map['talentopalco'] as int? ?? 1,
        dripEscolar: map['dripEscolar'] as int? ?? 1,
        coracaoDorama: map['coracaoDorama'] as int? ?? 1,
        queridinhoProf: map['queridinhoProf'] as int? ?? 1,
        cerebroTurbo: map['cerebroTurbo'] as int? ?? 1,
        caosControlado: map['caosControlado'] as int? ?? 1,
      );

  @override
  List<Object?> get props => [
    resenha, presencaVip, aura, modoParceiro, carisma, humorMilhoes,
    energiaGrupo, criatividadeCaotica, modoAtleta, talentopalco,
    dripEscolar, coracaoDorama, queridinhoProf, cerebroTurbo, caosControlado,
  ];
}

class Aluno extends Equatable {
  final String id;
  final String nome;
  final Curso curso;
  final int turmaAno;
  final String apelido;
  final DateTime dataNascimento;
  final CriteriosPopularidade criterios;

  const Aluno({
    required this.id,
    required this.nome,
    required this.curso,
    required this.turmaAno,
    required this.apelido,
    required this.dataNascimento,
    required this.criterios,
  });

  int get nivelLenda => criterios.nivelLenda;

  Aluno copyWith({
    String? id, String? nome, Curso? curso, int? turmaAno,
    String? apelido, DateTime? dataNascimento,
    CriteriosPopularidade? criterios,
  }) {
    return Aluno(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      curso: curso ?? this.curso,
      turmaAno: turmaAno ?? this.turmaAno,
      apelido: apelido ?? this.apelido,
      dataNascimento: dataNascimento ?? this.dataNascimento,
      criterios: criterios ?? this.criterios,
    );
  }

  @override
  List<Object?> get props => [id, nome, curso, turmaAno, apelido, dataNascimento, criterios];
}
