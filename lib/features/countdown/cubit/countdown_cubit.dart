import 'package:flutter_bloc/flutter_bloc.dart';

import 'countdown_info.dart';

class CountdownCubit extends Cubit<CountdownState> {
  CountdownCubit() : super(const LoadingCountdown());
}
