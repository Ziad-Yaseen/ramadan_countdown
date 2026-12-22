extension ArDate on DateTime {
  String arDate() {
    const weekdays = <int, String>{
      DateTime.monday: 'الإثنين',
      DateTime.tuesday: 'الثلاثاء',
      DateTime.wednesday: 'الأربعاء',
      DateTime.thursday: 'الخميس',
      DateTime.friday: 'الجمعة',
      DateTime.saturday: 'السبت',
      DateTime.sunday: 'الأحد',
    };

    const months = <int, String>{
      DateTime.january: 'يناير',
      DateTime.february: 'فبراير',
      DateTime.march: 'مارس',
      DateTime.april: 'أبريل',
      DateTime.may: 'مايو',
      DateTime.june: 'يونيو',
      DateTime.july: 'يوليو',
      DateTime.august: 'أغسطس',
      DateTime.september: 'سبتمبر',
      DateTime.october: 'أكتوبر',
      DateTime.november: 'نوفمبر',
      DateTime.december: 'ديسمبر',
    };

    final weekdayName = weekdays[weekday] ?? '';
    final monthName = months[month] ?? '';
    return '$weekdayName $day $monthName $year';
  }
}