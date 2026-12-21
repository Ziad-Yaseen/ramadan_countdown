import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../settings/cubit/settings_cubit.dart';
import '../domain/occasion_calculator.dart';
import 'countdown_info.dart';

class CountdownCubit extends Cubit<CountdownState> {
  CountdownCubit(this._settings, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(const LoadingCountdown()) {
    _tick();
    _settingsSub = _settings.stream.listen((_) => _tick());
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  final SettingsCubit _settings;

  final DateTime Function() _clock;

  late final StreamSubscription<int> _settingsSub;
  late final Timer _timer;

  void _tick() {
    if (isClosed) return;
    try {
      emit(computeCountdown(_clock(), offsetDays: _settings.state));
    } catch (e) {
      emit(ErrorCountdown(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _timer.cancel();
    _settingsSub.cancel();
    return super.close();
  }
}
