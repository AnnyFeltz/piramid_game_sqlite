import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_controller.dart';
import '../../domain/models/aluno_entity.dart';
import '../widgets/criterio_rating_tile.dart';
import 'package:intl/intl.dart';

const _criteriosLabels = [
  ('resenha', 'Resenha'),
  ('presencaVip', 'Presença VIP'),
  ('aura', 'Aura'),
  ('modoParceiro', 'Modo Parceiro'),
  ('carisma', 'Carisma Natural'),
  ('humorMilhoes', 'Humor de Milhões'),
  ('energiaGrupo', 'Energia de Grupo'),
  ('criatividadeCaotica', 'Criatividade Caótica'),
  ('modoAtleta', 'Modo Atleta'),
  ('talentopalco', 'Talento de Palco'),
  ('dripEscolar', 'Drip Escolar'),
  ('coracaoDorama', 'Coração de Dorama'),
  ('queridinhoProf', 'Queridinho dos Professores'),
  ('cerebroTurbo', 'Cérebro Turbo'),
  ('caosControlado', 'Caos Controlado'),
];

class AlunoDetalhesView extends StatelessWidget {
  final Aluno aluno;
  const AlunoDetalhesView({super.key, required this.aluno});

  int _criterioValue(String key) {
    final c = aluno.criterios;
    return switch (key) {
      'resenha' => c.resenha,
      'presencaVip' => c.presencaVip,
      'aura' => c.aura,
      'modoParceiro' => c.modoParceiro,
      'carisma' => c.carisma,
      'humorMilhoes' => c.humorMilhoes,
      'energiaGrupo' => c.energiaGrupo,
      'criatividadeCaotica' => c.criatividadeCaotica,
      'modoAtleta' => c.modoAtleta,
      'talentopalco' => c.talentopalco,
      'dripEscolar' => c.dripEscolar,
      'coracaoDorama' => c.coracaoDorama,
      'queridinhoProf' => c.queridinhoProf,
      'cerebroTurbo' => c.cerebroTurbo,
      'caosControlado' => c.caosControlado,
      _ => 1,
    };
  }

  Color _nivelColor(int nivel) {
    if (nivel >= 65) return Colors.amber;
    if (nivel >= 50) return Colors.green;
    if (nivel >= 35) return Colors.blue;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final color = _nivelColor(aluno.nivelLenda);
    return Scaffold(
      appBar: AppBar(
        title: Text(aluno.nome),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () =>
                context.goNamed(AppRouteNames.editarAluno, extra: aluno),
          ),
        ],
      ),
      body: ListView(
        padding: AppSpacing.paddingMd,
        children: [
          // Header card
          Card(
            child: Padding(
              padding: AppSpacing.paddingLg,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: color.withValues(alpha: 0.2),
                    child: Text(
                      aluno.nome[0].toUpperCase(),
                      style: context.textStyles.headlineLarge
                          ?.withColor(color),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(aluno.nome,
                      style: context.textStyles.headlineSmall?.semiBold),
                  Text('"${aluno.apelido}"',
                      style: context.textStyles.titleMedium?.withColor(
                          Theme.of(context).colorScheme.onSurfaceVariant)),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Chip(label: Text(aluno.curso.displayName)),
                      const SizedBox(width: AppSpacing.sm),
                      Chip(label: Text(aluno.turmaAno.toString())),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Nascimento: ${DateFormat('dd/MM/yyyy').format(aluno.dataNascimento)}',
                    style: context.textStyles.bodySmall
                        ?.withColor(Colors.grey),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xl, vertical: AppSpacing.md),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.emoji_events,
                            size: 32, color: Colors.amber),
                        Text(
                          '${aluno.nivelLenda}',
                          style: context.textStyles.headlineLarge?.bold
                              .withColor(color),
                        ),
                        Text('Nível Lenda',
                            style: context.textStyles.labelLarge
                                ?.withColor(color)),
                        Text('de 75 pontos possíveis',
                            style: context.textStyles.bodySmall
                                ?.withColor(Colors.grey)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Critérios de Popularidade',
              style: context.textStyles.titleLarge?.semiBold
                  .withColor(Theme.of(context).colorScheme.primary)),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: AppSpacing.paddingMd,
              child: Column(
                children: _criteriosLabels.map((tuple) {
                  return CriterioRatingTile(
                    label: tuple.$2,
                    descricao: '',
                    value: _criterioValue(tuple.$1),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }
}
