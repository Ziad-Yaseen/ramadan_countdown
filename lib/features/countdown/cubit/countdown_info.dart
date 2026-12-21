import 'package:equatable/equatable.dart';

enum RamadanTens { first, middle, last }

enum RuyaTarget { ramadan, eidFitr, eidAdha }

sealed class CountdownState extends Equatable {
  const CountdownState();

  @override
  List<Object?> get props => [];
}

final class LoadingCountdown extends CountdownState {
  const LoadingCountdown();
}

final class ErrorCountdown extends CountdownState {
  const ErrorCountdown([this.message]);

  final String? message;

  @override
  List<Object?> get props => [message];
}

sealed class CountdownActive extends CountdownState {
  const CountdownActive({required this.remaining, required this.cardDate});
  final Duration remaining;
  final DateTime cardDate;

  @override
  List<Object?> get props => [remaining, cardDate];
}

final class BeforeRamadan extends CountdownActive {
  const BeforeRamadan({required super.remaining, required super.cardDate});
}

final class WaqfatRamadan extends CountdownActive {
  const WaqfatRamadan({required super.remaining, required super.cardDate});
}

final class RamadanDay extends CountdownActive {
  const RamadanDay({
    required super.remaining,
    required super.cardDate,
    required this.dayOfRamadan,
    required this.tens,
  });
  final int dayOfRamadan;
  final RamadanTens tens;

  bool get isOddNight => tens == RamadanTens.last && dayOfRamadan.isOdd;

  @override
  List<Object?> get props => [...super.props, dayOfRamadan, tens];
}

final class LaylatAlRuya extends CountdownActive {
  const LaylatAlRuya({
    required super.remaining,
    required super.cardDate,
    required this.target,
  });
  final RuyaTarget target;

  @override
  List<Object?> get props => [...super.props, target];
}

final class WaqfatFitr extends CountdownActive {
  const WaqfatFitr({required super.remaining, required super.cardDate});
}

final class EidFitr extends CountdownActive {
  const EidFitr({
    required super.remaining,
    required super.cardDate,
    required this.eidDay,
    required this.arafahDate,
  });

  final int eidDay;

  final DateTime arafahDate;

  @override
  List<Object?> get props => [...super.props, eidDay, arafahDate];
}

final class BeforeAdha extends CountdownActive {
  const BeforeAdha({
    required super.remaining,
    required super.cardDate,
    required this.arafahDate,
  });

  final DateTime arafahDate;

  @override
  List<Object?> get props => [...super.props, arafahDate];
}

final class Arafah extends CountdownActive {
  const Arafah({required super.remaining, required super.cardDate});
}

final class EidAdha extends CountdownActive {
  const EidAdha({
    required super.remaining,
    required super.cardDate,
    required this.eidDay,
  });

  final int eidDay;

  @override
  List<Object?> get props => [...super.props, eidDay];
}
