import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_keys.dart';
import '../../../core/utils/prefs_helper.dart';

class SettingsCubit extends Cubit<int> {
  SettingsCubit() : super(PrefsHelper.getInt(AppKeys.date) ?? 0);
  static const int maxOffset = 2;

  Future<void> addOne() => _setOffset(state + 1);

  Future<void> subtractOne() => _setOffset(state - 1);

  Future<void> _setOffset(int val) async {
    final next = val.clamp(-maxOffset, maxOffset).toInt();
    if (next == state) return;
    emit(next);
    await PrefsHelper.setInt(AppKeys.date, next);
  }
}
