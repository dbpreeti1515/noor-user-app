import 'package:intl/intl.dart';

class TFormatter {
  static String formatPhoneNumber(String phoneNumber) {
    if (phoneNumber.length == 10) {
      return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(3, 6)}-${phoneNumber.substring(6)}';
    } else if (phoneNumber.length == 11) {
      return '(${phoneNumber.substring(0, 4)}) ${phoneNumber.substring(4, 7)}-${phoneNumber.substring(7)}';
    }
    return phoneNumber;
  }

  static String currencyFormat(double amount) {
    return NumberFormat.currency(locale: 'en_US', symbol: '\$').format(amount);
  }

  static String formatDate(DateTime? date) {
    if (date == null) return '';
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String getFormattedDate(DateTime? date) {
    if (date == null) return '';
    return DateFormat('dd-MM-yyyy').format(date);
  }

  static String formatBidDate(dynamic date) {
    if (date == null) return '';
    if (date is DateTime) {
      return DateFormat('dd MMM yyyy, hh:mm a').format(date.toLocal());
    }
    if (date is String && date.isNotEmpty) {
      try {
        final dateTime = DateTime.parse(date).toLocal();
        return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
      } catch (e) {
        return date;
      }
    }
    return '';
  }

  static String formatTripDate(dynamic date) {
    if (date == null) return '';
    if (date is DateTime) {
      return DateFormat('dd-MM-yyyy').format(date.toLocal());
    }
    if (date is String && date.isNotEmpty) {
      try {
        final dateTime = DateTime.parse(date).toLocal();
        return DateFormat('dd-MM-yyyy').format(dateTime);
      } catch (e) {
        return date;
      }
    }
    return '';
  }

  static String timeAgo(String isoDate) {
    DateTime dateTime;

    try {
      dateTime = DateTime.parse(isoDate);

      // Convert ONLY if UTC
      if (dateTime.isUtc) {
        dateTime = dateTime.toLocal();
      }
    } catch (_) {
      return '';
    }

    final now = DateTime.now();
    Duration difference = now.difference(dateTime);

    // 🚨 Future time protection
    if (difference.isNegative) {
      difference = difference.abs();

      if (difference.inMinutes < 1) {
        return 'Just now';
      }
      if (difference.inMinutes < 60) {
        return 'In ${difference.inMinutes} minutes';
      }
      if (difference.inHours < 24) {
        return 'In ${difference.inHours} hours';
      }
      return 'In ${difference.inDays} days';
    }

    if (difference.inSeconds < 60) {
      return 'Just now';
    }
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    }
    if (difference.inHours < 24) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    }
    if (difference.inDays == 1) {
      return 'Yesterday';
    }
    if (difference.inDays < 30) {
      return '${difference.inDays} days ago';
    }
    if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    }

    final years = (difference.inDays / 365).floor();
    return '$years year${years > 1 ? 's' : ''} ago';
  }
}
