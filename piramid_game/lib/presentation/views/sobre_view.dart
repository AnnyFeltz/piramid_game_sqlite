import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_controller.dart';

class SobreView extends StatelessWidget {
  const SobreView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre o App')),
      body: ListView(
        padding: AppSpacing.paddingLg,
        children: [
          Center(
            child: Icon(Icons.emoji_events,
                size: 80, color: Theme.of(context).colorScheme.secondary),
          ),
          const SizedBox(height: AppSpacing.lg),
          Center(
            child: Text('PirâmidGame IFPR-Pgua',
                style: context.textStyles.headlineSmall?.bold
                    .withColor(Theme.of(context).colorScheme.primary)),
          ),
          Center(
            child: Text('IFPR – Campus Paranaguá',
                style: context.textStyles.bodyMedium?.withColor(Colors.grey)),
          ),
          const SizedBox(height: AppSpacing.xl),
          _InfoCard(
            titulo: 'Objetivo',
            conteudo:
                'O Ranking de Popularidade dos Alunos é um aplicativo desenvolvido em '
                'Flutter para fins didáticos. Ele permite cadastrar alunos do IFPR – '
                'Campus Paranaguá e avaliá-los em critérios descontraídos de convivência, '
                'destaque e participação na turma.',
          ),
          const SizedBox(height: AppSpacing.md),
          _InfoCard(
            titulo: 'Como funciona',
            conteudo:
                'Cada aluno recebe notas de 1 a 5 estrelas em 15 categorias. '
                'A soma dessas notas forma o Nível Lenda, que vai de 15 a 75 pontos, '
                'usado para organizar o ranking geral.',
          ),
          const SizedBox(height: AppSpacing.md),
          _InfoCard(
            titulo: 'Critérios avaliados',
            conteudo:
                '• Resenha\n• Presença VIP\n• Aura\n• Modo Parceiro\n'
                '• Carisma Natural\n• Humor de Milhões\n• Energia de Grupo\n'
                '• Criatividade Caótica\n• Modo Atleta\n• Talento de Palco\n'
                '• Drip Escolar\n• Coração de Dorama\n• Queridinho dos Professores\n'
                '• Cérebro Turbo\n• Caos Controlado',
          ),
          const SizedBox(height: AppSpacing.md),
          _InfoCard(
            titulo: 'Armazenamento',
            conteudo:
                'Todos os dados são armazenados localmente no dispositivo '
                'utilizando SharedPreferences. Nenhuma informação é enviada para servidores externos.',
          ),
          const SizedBox(height: AppSpacing.md),
          _InfoCard(
            titulo: 'Tema claro / escuro',
            conteudo:
                'O aplicativo suporta alternância entre tema claro e escuro em '
                'tempo de execução. Use o ícone de lua/sol na barra superior para trocar.',
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Desenvolvido por alunos de TADS – IFPR Campus Paranaguá',
            textAlign: TextAlign.center,
            style: context.textStyles.bodySmall?.withColor(Colors.grey),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String titulo;
  final String conteudo;
  const _InfoCard({required this.titulo, required this.conteudo});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppSpacing.paddingMd,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo,
                style: context.textStyles.titleMedium?.semiBold
                    .withColor(Theme.of(context).colorScheme.primary)),
            const SizedBox(height: AppSpacing.sm),
            Text(conteudo, style: context.textStyles.bodyMedium),
          ],
        ),
      ),
    );
  }
}
