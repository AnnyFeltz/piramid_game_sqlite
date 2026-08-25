import 'package:signals_flutter/signals_flutter.dart';
import 'result.dart';

abstract interface class ICommand<S, E> {
  Future<Result<S, E>> execute();
}

abstract base class Command<S, E> implements ICommand<S, E> {
  final _running = signal(false);
  final _result = signal<Result<S, E>?>(null);

  ReadonlySignal<bool> get isExecuting => _running.readonly();
  ReadonlySignal<Result<S, E>?> get result => _result.readonly();

  late final hasResult = computed(() => _result.value != null);
  late final hasError = computed(() => _result.value?.isFailure ?? false);
  late final isSuccess = computed(() => _result.value?.isSuccess ?? false);

  Future<Result<S, E>> call() async {
    if (_running.value) return _result.value ?? await execute();
    _running.value = true;
    _result.value = null;
    try {
      _result.value = await execute();
      return _result.value!;
    } finally {
      _running.value = false;
    }
  }

  void clear() => _result.value = null;
  void reset() { _running.value = false; clear(); }
}

abstract base class ParameterizedCommand<S, E, P> extends Command<S, E> {
  P? _parameter;
  set parameter(P? value) => _parameter = value;
  P? get parameter => _parameter;

  Future<Result<S, E>> executeWith(P parameter) {
    _parameter = parameter;
    return call();
  }
}
