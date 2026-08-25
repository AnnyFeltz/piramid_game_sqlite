import 'package:go_router/go_router.dart';
import '../../presentation/views/splash_view.dart';
import '../../presentation/views/home_view.dart';
import '../../presentation/views/aluno_form_view.dart';
import '../../presentation/views/aluno_detalhes_view.dart';
import '../../presentation/views/ranking_view.dart';
import '../../presentation/views/sobre_view.dart';
import '../../domain/models/aluno_entity.dart';

class AppRouteNames {
  static const splash = 'splash';
  static const home = 'home';
  static const novoAluno = 'novo_aluno';
  static const editarAluno = 'editar_aluno';
  static const detalhesAluno = 'detalhes_aluno';
  static const ranking = 'ranking';
  static const sobre = 'sobre';
}

class AppPaths {
  static const splash = '/';
  static const home = '/home';
  static const novoAluno = '/aluno/novo';
  static const editarAluno = '/aluno/editar';
  static const detalhesAluno = '/aluno/detalhes';
  static const ranking = '/ranking';
  static const sobre = '/sobre';
}

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppPaths.splash,
    routes: [
      GoRoute(
        path: AppPaths.splash,
        name: AppRouteNames.splash,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: SplashView()),
      ),
      GoRoute(
        path: AppPaths.home,
        name: AppRouteNames.home,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: HomeView()),
      ),
      GoRoute(
        path: AppPaths.novoAluno,
        name: AppRouteNames.novoAluno,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: AlunoFormView()),
      ),
      GoRoute(
        path: AppPaths.editarAluno,
        name: AppRouteNames.editarAluno,
        pageBuilder: (context, state) {
          final aluno = state.extra as Aluno;
          return NoTransitionPage(child: AlunoFormView(aluno: aluno));
        },
      ),
      GoRoute(
        path: AppPaths.detalhesAluno,
        name: AppRouteNames.detalhesAluno,
        pageBuilder: (context, state) {
          final aluno = state.extra as Aluno;
          return NoTransitionPage(child: AlunoDetalhesView(aluno: aluno));
        },
      ),
      GoRoute(
        path: AppPaths.ranking,
        name: AppRouteNames.ranking,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: RankingView()),
      ),
      GoRoute(
        path: AppPaths.sobre,
        name: AppRouteNames.sobre,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: SobreView()),
      ),
    ],
  );
}
