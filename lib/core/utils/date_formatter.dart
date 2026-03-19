import 'package:intl/intl.dart';

abstract final class DateFormatter {
  static String formatEventDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final eventDay = DateTime(date.year, date.month, date.day);

    if (eventDay == today) {
      return 'Today • ${DateFormat.jm().format(date)}';
    } else if (eventDay == tomorrow) {
      return 'Tomorrow • ${DateFormat.jm().format(date)}';
    } else if (date.difference(now).inDays < 7) {
      return DateFormat('EEEE • h:mm a').format(date);
    }
    return DateFormat('EEE, MMM d • h:mm a').format(date);
  }

  static String formatFullDate(DateTime date) {
    return DateFormat('EEEE, MMMM d, y').format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat.jm().format(date);
  }

  static String formatDateRange(DateTime start, DateTime end) {
    if (start.day == end.day &&
        start.month == end.month &&
        start.year == end.year) {
      return '${DateFormat('EEE, MMM d').format(start)} • ${DateFormat.jm().format(start)} - ${DateFormat.jm().format(end)}';
    }
    return '${DateFormat('MMM d').format(start)} - ${DateFormat('MMM d, y').format(end)}';
  }

  static String timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('MMM d').format(date);
  }
}
