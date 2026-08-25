import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import 'package:signals_flutter/signals_flutter.dart';
import '../../core/di/dependency_injection.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_controller.dart';
import '../../domain/models/aluno_entity.dart';
import '../controllers/aluno_viewmodel.dart';
import '../widgets/criterio_rating_tile.dart';

const _criteriosInfo = [
  ('resenha',             'Resenha',                    'Anima a turma e puxa conversa'),
  ('presencaVip',         'Presença VIP',               'É lembrado e reconhecido pelos colegas'),
  ('aura',                'Aura',                       'Energia, estilo e impacto no ambiente'),
  ('modoParceiro',        'Modo Parceiro',              'Colabora e demonstra espírito de parceria'),
  ('carisma',             'Carisma Natural',            'Facilidade de socializar e criar relações'),
  ('humorMilhoes',        'Humor de Milhões',           'Bom humor e momentos divertidos'),
  ('energiaGrupo',        'Energia de Grupo',           'Participa de trabalhos e eventos coletivos'),
  ('criatividadeCaotica', 'Criatividade Caótica',       'Ideias diferentes e soluções inesperadas'),
  ('modoAtleta',          'Modo Atleta',                'Aptidão esportiva e espírito competitivo'),
  ('talentopalco',        'Talento de Palco',           'Aptidão artística e presença em apresentações'),
  ('dripEscolar',         'Drip Escolar',               'Estilo pessoal e presença visual'),
  ('coracaoDorama',       'Coração de Dorama',          'Carisma afetivo e gentileza'),
  ('queridinhoProf',      'Queridinho dos Professores', 'Boa relação com professores'),
  ('cerebroTurbo',        'Cérebro Turbo',              'Desempenho nos estudos e raciocínio'),
  ('caosControlado',      'Caos Controlado',            'Bagunceiro, mas dentro dos limites saudáveis'),
];

class AlunoFormView extends StatefulWidget {
  final Aluno? aluno;
  const AlunoFormView({super.key, this.aluno});

  @override
  State<AlunoFormView> createState() => _AlunoFormViewState();
}

class _AlunoFormViewState extends State<AlunoFormView> {
  late final AlunoViewModel _vm;
  late final ThemeController _theme;
  final _formKey = GlobalKey<FormState>();

  // Controllers com FocusNodes para destacar campos com erro
  late final TextEditingController _nomeCtrl;
  late final TextEditingController _apelidoCtrl;
  final _nomeFocus    = FocusNode();
  final _apelidoFocus = FocusNode();

  late Curso _cursoPicked;
  late int _anoPicked;
  late DateTime _dataNasc;
  late Map<String, int> _criterios;

  // Flags de erro para campos não-TextFormField
  bool _cursoTouched    = false;
  bool _anoTouched      = false;
  bool _dataTouched     = false;
  bool _submitted       = false; // true após primeira tentativa de salvar

  bool get isEditing => widget.aluno != null;

  @override
  void initState() {
    super.initState();
    _vm = injector.get<AlunoViewModel>();
    _theme = injector.get<ThemeController>();
    final a = widget.aluno;
    _nomeCtrl   = TextEditingController(text: a?.nome ?? '');
    _apelidoCtrl = TextEditingController(text: a?.apelido ?? '');
    _cursoPicked = a?.curso ?? Curso.info;
    _anoPicked   = a?.turmaAno ?? 2024;
    _dataNasc    = a?.dataNascimento ?? DateTime(2000);
    final c = a?.criterios ?? const CriteriosPopularidade();
    _criterios = {
      'resenha':             c.resenha,
      'presencaVip':         c.presencaVip,
      'aura':                c.aura,
      'modoParceiro':        c.modoParceiro,
      'carisma':             c.carisma,
      'humorMilhoes':        c.humorMilhoes,
      'energiaGrupo':        c.energiaGrupo,
      'criatividadeCaotica': c.criatividadeCaotica,
      'modoAtleta':          c.modoAtleta,
      'talentopalco':        c.talentopalco,
      'dripEscolar':         c.dripEscolar,
      'coracaoDorama':       c.coracaoDorama,
      'queridinhoProf':      c.queridinhoProf,
      'cerebroTurbo':        c.cerebroTurbo,
      'caosControlado':      c.caosControlado,
    };
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _apelidoCtrl.dispose();
    _nomeFocus.dispose();
    _apelidoFocus.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dataNasc,
      firstDate: DateTime(1980),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _dataNasc   = picked;
        _dataTouched = true;
      });
    }
  }

  // Valida tudo sem mostrar SnackBar/dialog de erro — apenas marca o form
  bool _validar() {
    setState(() => _submitted = true);
    return _formKey.currentState!.validate();
  }

  void _salvar() {
    if (!_validar()) {
      // Foca no primeiro campo de texto inválido
      if (_nomeCtrl.text.trim().isEmpty) {
        FocusScope.of(context).requestFocus(_nomeFocus);
      }
      // Não navega, não mostra dialog — só destaca os campos
      return;
    }

    final criterios = CriteriosPopularidade(
      resenha:             _criterios['resenha']!,
      presencaVip:         _criterios['presencaVip']!,
      aura:                _criterios['aura']!,
      modoParceiro:        _criterios['modoParceiro']!,
      carisma:             _criterios['carisma']!,
      humorMilhoes:        _criterios['humorMilhoes']!,
      energiaGrupo:        _criterios['energiaGrupo']!,
      criatividadeCaotica: _criterios['criatividadeCaotica']!,
      modoAtleta:          _criterios['modoAtleta']!,
      talentopalco:        _criterios['talentopalco']!,
      dripEscolar:         _criterios['dripEscolar']!,
      coracaoDorama:       _criterios['coracaoDorama']!,
      queridinhoProf:      _criterios['queridinhoProf']!,
      cerebroTurbo:        _criterios['cerebroTurbo']!,
      caosControlado:      _criterios['caosControlado']!,
    );

    final aluno = Aluno(
      id:             widget.aluno?.id ?? const Uuid().v4(),
      nome:           _nomeCtrl.text.trim(),
      apelido:        _apelidoCtrl.text.trim(),
      curso:          _cursoPicked,
      turmaAno:       _anoPicked,
      dataNascimento: _dataNasc,
      criterios:      criterios,
    );

    if (isEditing) {
      _vm.commands.atualizarAluno(aluno);
    } else {
      _vm.commands.salvarAluno(aluno);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isEditing
            ? '${aluno.nome} atualizado!'
            : '${aluno.nome} cadastrado!'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
    context.goNamed(AppRouteNames.home);
  }

  // Cor de borda de destaque quando há erro após tentativa de salvar
  BorderSide _errorBorder(BuildContext context) => BorderSide(
        color: Theme.of(context).colorScheme.error,
        width: 2,
      );

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Aluno' : 'Novo Aluno'),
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
      body: Form(
        key: _formKey,
        // autovalidateMode ativado só após primeira tentativa de salvar
        autovalidateMode: _submitted
            ? AutovalidateMode.onUserInteraction
            : AutovalidateMode.disabled,
        child: ListView(
          padding: AppSpacing.paddingMd,
          children: [
            // ─── DADOS BÁSICOS ────────────────────────────────────────────
            _SectionTitle(title: 'Dados do Aluno'),
            const SizedBox(height: AppSpacing.md),

            // Nome — obrigatório
            TextFormField(
              controller:  _nomeCtrl,
              focusNode:   _nomeFocus,
              decoration: const InputDecoration(
                labelText:   'Nome *',
                prefixIcon:  Icon(Icons.person),
                border:      OutlineInputBorder(),
                helperText:  'Campo obrigatório',
              ),
              textCapitalization: TextCapitalization.words,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Informe o nome do aluno' : null,
            ),
            const SizedBox(height: AppSpacing.md),

            // Apelido
            TextFormField(
              controller: _apelidoCtrl,
              focusNode:  _apelidoFocus,
              decoration: const InputDecoration(
                labelText:  'Apelido',
                prefixIcon: Icon(Icons.badge),
                border:     OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: AppSpacing.md),

            // Curso
            DropdownButtonFormField<Curso>(
              value: _cursoPicked,
              decoration: const InputDecoration(
                labelText:  'Curso',
                prefixIcon: Icon(Icons.school),
                border:     OutlineInputBorder(),
              ),
              items: Curso.values
                  .map((c) => DropdownMenuItem(value: c, child: Text(c.displayName)))
                  .toList(),
              onChanged: (v) => setState(() {
                _cursoPicked  = v!;
                _cursoTouched = true;
              }),
            ),
            const SizedBox(height: AppSpacing.md),

            // Turma/Ano
            DropdownButtonFormField<int>(
              value: _anoPicked,
              decoration: const InputDecoration(
                labelText:  'Turma/Ano',
                prefixIcon: Icon(Icons.calendar_today),
                border:     OutlineInputBorder(),
              ),
              items: List.generate(2026 - 1998 + 1, (i) => 1998 + i)
                  .reversed
                  .map((y) => DropdownMenuItem(value: y, child: Text(y.toString())))
                  .toList(),
              onChanged: (v) => setState(() {
                _anoPicked  = v!;
                _anoTouched = true;
              }),
            ),
            const SizedBox(height: AppSpacing.md),

            // Data de nascimento — destaque de erro se não tocado após submit
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText:   'Data de Nascimento',
                  prefixIcon:  const Icon(Icons.cake),
                  suffixIcon:  const Icon(Icons.edit_calendar),
                  border:      const OutlineInputBorder(),
                  // Borda vermelha se submetido e data ainda é o valor default
                  enabledBorder: (_submitted && !_dataTouched && !isEditing)
                      ? OutlineInputBorder(
                          borderSide: _errorBorder(context),
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                        )
                      : null,
                  errorText: (_submitted && !_dataTouched && !isEditing)
                      ? 'Selecione a data de nascimento'
                      : null,
                ),
                child: Text(
                  '${_dataNasc.day.toString().padLeft(2, '0')}/'
                  '${_dataNasc.month.toString().padLeft(2, '0')}/'
                  '${_dataNasc.year}',
                  style: TextStyle(
                    color: (_submitted && !_dataTouched && !isEditing)
                        ? colorScheme.error
                        : null,
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // ─── CRITÉRIOS ────────────────────────────────────────────────
            _SectionTitle(title: 'Critérios de Popularidade'),
            Text(
              'Avalie de 1 a 5 estrelas em cada critério',
              style: context.textStyles.bodySmall?.withColor(Colors.grey),
            ),
            const SizedBox(height: AppSpacing.md),

            ...(_criteriosInfo.map((tuple) {
              final key   = tuple.$1;
              final label = tuple.$2;
              final desc  = tuple.$3;
              return CriterioRatingTile(
                label:       label,
                descricao:   desc,
                value:       _criterios[key]!,
                interactive: true,
                onChanged:   (v) => setState(() => _criterios[key] = v),
              );
            })),

            const SizedBox(height: AppSpacing.lg),

            // Resumo pontuação
            Container(
              padding: AppSpacing.paddingMd,
              decoration: BoxDecoration(
                color: colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: colorScheme.primary, width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.emoji_events, color: Colors.amber),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'Nível Lenda: ${_criterios.values.reduce((a, b) => a + b)} pts',
                    style: context.textStyles.titleMedium?.bold
                        .withColor(colorScheme.primary),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            FilledButton.icon(
              onPressed: _salvar,
              icon:  const Icon(Icons.save),
              label: Text(isEditing ? 'Salvar Alterações' : 'Cadastrar Aluno'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.textStyles.titleLarge?.semiBold
          .withColor(Theme.of(context).colorScheme.primary),
    );
  }
}