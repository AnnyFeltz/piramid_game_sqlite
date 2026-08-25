import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../../core/di/dependency_injection.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_controller.dart';
import '../../domain/models/aluno_entity.dart';
import '../controllers/aluno_viewmodel.dart';

class RankingView extends StatefulWidget {
  const RankingView({super.key});

  @override
  State<RankingView> createState() => _RankingViewState();
}

class _RankingViewState extends State<RankingView> {
  late final AlunoViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = injector.get<AlunoViewModel>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _vm.commands.carregarRanking();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🏆 Ranking de Popularidade'),
      ),
      body: Watch((_) {
        final loading = _vm.commands.rankingCommand.isExecuting.value;
        final ranking = _vm.state.ranking.value;

        if (loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (ranking.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.leaderboard, size: 72, color: Colors.grey),
                const SizedBox(height: AppSpacing.md),
                Text('Nenhum aluno no ranking',
                    style: context.textStyles.titleMedium),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: AppSpacing.paddingMd,
          itemCount: ranking.length,
          itemBuilder: (context, i) {
            return _RankingItem(
              posicao: i + 1,
              aluno: ranking[i],
              onTap: () => context.goNamed(
                AppRouteNames.detalhesAluno,
                extra: ranking[i],
              ),
            );
          },
        );
      }),
    );
  }
}

class _RankingItem extends StatelessWidget {
  final int posicao;
  final Aluno aluno;
  final VoidCallback onTap;

  const _RankingItem({
    required this.posicao,
    required this.aluno,
    required this.onTap,
  });

  Widget _medalha(int pos) {
    if (pos == 1) return const Text('🥇', style: TextStyle(fontSize: 28));
    if (pos == 2) return const Text('🥈', style: TextStyle(fontSize: 28));
    if (pos == 3) return const Text('🥉', style: TextStyle(fontSize: 28));
    return SizedBox(
      width: 28,
      child: Text(
        '$pos°',
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        textAlign: TextAlign.center,
      ),
    );
  }

  Color _barColor(int nivel) {
    if (nivel >= 65) return Colors.amber;
    if (nivel >= 50) return Colors.green;
    if (nivel >= 35) return Colors.blue;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final color = _barColor(aluno.nivelLenda);
    final pct = aluno.nivelLenda / 75;
    final isTop3 = posicao <= 3;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      color: isTop3
          ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.08)
          : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: AppSpacing.paddingMd,
          child: Column(
            children: [
              Row(
                children: [
                  _medalha(posicao),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(aluno.nome,
                            style:
                                context.textStyles.titleMedium?.semiBold),
                        Text(
                          '"${aluno.apelido}" · ${aluno.curso.displayName} ${aluno.turmaAno}',
                          style: context.textStyles.bodySmall?.withColor(
                              Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${aluno.nivelLenda}',
                        style: context.textStyles.titleLarge?.bold
                            .withColor(color),
                      ),
                      Text('pts',
                          style:
                              context.textStyles.labelSmall?.withColor(color)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: pct,
                  backgroundColor:
                      Theme.of(context).colorScheme.surfaceContainerHighest,
                  color: color,
                  minHeight: 6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
