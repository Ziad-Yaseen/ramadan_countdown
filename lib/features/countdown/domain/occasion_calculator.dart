import 'package:hijri/hijri_calendar.dart';

import '../cubit/countdown_info.dart';

CountdownActive computeCountdown(DateTime now, {int offsetDays = 0}) {
  final today = DateTime(now.year, now.month, now.day + offsetDays);
  final h = HijriCalendar.fromDate(today);
  final y = h.hYear, m = h.hMonth, d = h.hDay;
  final isLastDay = d == h.lengthOfMonth;

  DateTime greg(int hy, int hm, int hd) {
    final g = HijriCalendar().hijriToGregorian(hy, hm, hd);
    return DateTime(g.year, g.month, g.day - offsetDays);
  }

  Duration until(DateTime target) {
    final r = target.difference(now);
    return r.isNegative ? Duration.zero : r;
  }

  DateTime nextRamadan() => greg(m >= 9 ? y + 1 : y, 9, 1);

  final tomorrow = DateTime(now.year, now.month, now.day + 1);

  switch (m) {
    case 9:
      {
        final eid = greg(y, 10, 1);

        if (d == 29) {
          return LaylatAlRuya(
            remaining: until(tomorrow),
            cardDate: tomorrow,
            target: RuyaTarget.eidFitr,
          );
        }
        if (isLastDay) {
          return WaqfatFitr(remaining: until(eid), cardDate: eid);
        }
        return RamadanDay(
          remaining: until(eid),
          cardDate: eid,
          dayOfRamadan: d,
          tens: d <= 10
              ? RamadanTens.first
              : d <= 20
              ? RamadanTens.middle
              : RamadanTens.last,
        );
      }

    case 10:
      {
        final adha = greg(y, 12, 10);
        final arafah = greg(y, 12, 9);
        if (d <= 3) {
          return EidFitr(
            remaining: until(adha),
            cardDate: adha,
            eidDay: d,
            arafahDate: arafah,
          );
        }
        return BeforeAdha(
          remaining: until(adha),
          cardDate: adha,
          arafahDate: arafah,
        );
      }

    case 11:
      {
        if (d == 29) {
          return LaylatAlRuya(
            remaining: until(tomorrow),
            cardDate: tomorrow,
            target: RuyaTarget.eidAdha,
          );
        }
        final adha = greg(y, 12, 10);
        return BeforeAdha(
          remaining: until(adha),
          cardDate: adha,
          arafahDate: greg(y, 12, 9),
        );
      }

    case 12:
      {
        final adha = greg(y, 12, 10);
        if (d < 9) {
          return BeforeAdha(
            remaining: until(adha),
            cardDate: adha,
            arafahDate: greg(y, 12, 9),
          );
        }
        if (d == 9) return Arafah(remaining: until(adha), cardDate: adha);
        final ramadan = nextRamadan();
        if (d <= 13) {
          return EidAdha(
            remaining: until(ramadan),
            cardDate: ramadan,
            eidDay: d - 9,
          );
        }
        return BeforeRamadan(remaining: until(ramadan), cardDate: ramadan);
      }

    default:
      {
        final ramadan = greg(y, 9, 1);

        if (m == 8 && d == 29) {
          return LaylatAlRuya(
            remaining: until(tomorrow),
            cardDate: tomorrow,
            target: RuyaTarget.ramadan,
          );
        }
        if (m == 8 && isLastDay) {
          return WaqfatRamadan(remaining: until(ramadan), cardDate: ramadan);
        }
        return BeforeRamadan(remaining: until(ramadan), cardDate: ramadan);
      }
  }
}
