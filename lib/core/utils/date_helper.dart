import 'package:intl/intl.dart';

class DateHelper {
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('MMM dd, yyyy hh:mm a').format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat('hh:mm a').format(date);
  }

  static int daysUntilRenewal(int renewalDay, DateTime? lastRenewal) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    int targetMonth = today.month;
    int targetYear = today.year;
    
    if (today.day >= renewalDay) {
      if (targetMonth == 12) {
        targetMonth = 1;
        targetYear++;
      } else {
        targetMonth++;
      }
    }
    
    final daysInMonth = DateTime(targetYear, targetMonth + 1, 0).day;
    final actualRenewalDay = renewalDay > daysInMonth ? daysInMonth : renewalDay;
    
    final nextRenewal = DateTime(targetYear, targetMonth, actualRenewalDay);
    
    return nextRenewal.difference(today).inDays;
  }
}
