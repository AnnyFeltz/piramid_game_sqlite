import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../../core/di/dependency_injection.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_controller.dart';
import '../../domain/models/aluno_entity.dart';
import '../controllers/aluno_viewmodel.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final AlunoViewModel _vm;
  late final ThemeController _theme;

  @override
  void initState() {
    super.initState();
    _vm = injector.get<AlunoViewModel>();
    _theme = injector.get<ThemeController>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _vm.commands.carregarAlunos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PirâmidGame'),
        actions: [
          Watch((_) => IconButton(
            icon: Icon(_theme.isLightMode.value
                ? Icons.dark_mode
                : Icons.light_mode),
            tooltip: 'Alternar tema',
            onPressed: _theme.toggleTheme,
          )),
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Sobre',
            onPressed: () => context.goNamed(AppRouteNames.sobre),
          ),
        ],
      ),
      body: Watch((_) {
        final isLoading =
            _vm.commands.getTodosCommand.isExecuting.value;
        final alunos = _vm.state.alunos.value;

        if (isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (alunos.isEmpty) {
          return _EmptyState(
            onNovoAluno: () => context.goNamed(AppRouteNames.novoAluno),
          );
        }

        return RefreshIndicator(
          onRefresh: () => _vm.commands.carregarAlunos(),
          child: ListView.builder(
            padding: AppSpacing.paddingMd,
            itemCount: alunos.length,
            itemBuilder: (context, i) {
              final aluno = alunos[i];
              return _AlunoCard(
                aluno: aluno,
                onTap: () => context.goNamed(
                  AppRouteNames.detalhesAluno,
                  extra: aluno,
                ),
                onEdit: () => context.goNamed(
                  AppRouteNames.editarAluno,
                  extra: aluno,
                ),
                onDelete: () => _confirmDelete(context, aluno),
              );
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.goNamed(AppRouteNames.novoAluno),
        icon: const Icon(Icons.person_add),
        label: const Text('Novo Aluno'),
      ),
      bottomNavigationBar: _BottomBar(
        onRanking: () => context.goNamed(AppRouteNames.ranking),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, Aluno aluno) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar exclusão'),
        content: Text('Deseja remover ${aluno.nome} do ranking?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Remover')),
        ],
      ),
    );
    if (confirm == true && mounted) {
      await _vm.commands.deletarAluno(aluno);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${aluno.nome} removido.')),
        );
      }
    }
  }
}

class _BottomBar extends StatelessWidget {
  final VoidCallback onRanking;
  const _BottomBar({required this.onRanking});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: AppSpacing.paddingMd,
        child: FilledButton.icon(
          onPressed: onRanking,
          icon: const Icon(Icons.leaderboard),
          label: const Text('Ver Ranking'),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            backgroundColor: Theme.of(context).colorScheme.secondary,
            foregroundColor: Theme.of(context).colorScheme.onSecondary,
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onNovoAluno;
  const _EmptyState({required this.onNovoAluno});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppSpacing.paddingXl,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.people_outline, size: 80, color: Colors.grey),
            const SizedBox(height: AppSpacing.lg),
            Text('Nenhum aluno cadastrado',
                style: context.textStyles.titleMedium,
                textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Cadastre alunos e veja quem chega ao Nível Lenda!',
              textAlign: TextAlign.center,
              style: context.textStyles.bodyMedium?.withColor(Colors.grey),
            ),
            const SizedBox(height: AppSpacing.xl),
            FilledButton.icon(
              onPressed: onNovoAluno,
              icon: const Icon(Icons.person_add),
              label: const Text('Cadastrar Aluno'),
            ),
          ],
        ),
      ),
    );
  }
}

class _AlunoCard extends StatelessWidget {
  final Aluno aluno;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _AlunoCard({
    required this.aluno,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  Color _levelColor(int nivel) {
    if (nivel >= 65) return Colors.amber;
    if (nivel >= 50) return Colors.green;
    if (nivel >= 35) return Colors.blue;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final color = _levelColor(aluno.nivelLenda);
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: AppSpacing.paddingMd,
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.2),
                child: Text(
                  aluno.nome[0].toUpperCase(),
                  style: TextStyle(color: color, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(aluno.nome,
                        style: context.textStyles.titleMedium?.semiBold),
                    Text(
                      '${aluno.apelido} · ${aluno.curso.displayName} ${aluno.turmaAno}',
                      style: context.textStyles.bodySmall?.withColor(
                          Theme.of(context).colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${aluno.nivelLenda} pts',
                    style: context.textStyles.titleMedium?.semiBold
                        .withColor(color),
                  ),
                  Text('Nível Lenda',
                      style: context.textStyles.labelSmall
                          ?.withColor(Colors.grey)),
                ],
              ),
              const SizedBox(width: AppSpacing.sm),
              PopupMenuButton<String>(
                onSelected: (v) {
                  if (v == 'edit') onEdit();
                  if (v == 'delete') onDelete();
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(
                      value: 'edit',
                      child: Row(children: [
                        Icon(Icons.edit, size: 18),
                        SizedBox(width: 8),
                        Text('Editar'),
                      ])),
                  const PopupMenuItem(
                      value: 'delete',
                      child: Row(children: [
                        Icon(Icons.delete, size: 18, color: Colors.red),
                        SizedBox(width: 8),
                        Text('Remover',
                            style: TextStyle(color: Colors.red)),
                      ])),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
