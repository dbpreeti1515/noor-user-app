import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;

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

  static String timeAgo(dynamic date) {
    if (date == null) return '';
    if (date is DateTime) {
      return timeago.format(date.toLocal());
    }
    if (date is String && date.isNotEmpty) {
      try {
        final dateTime = DateTime.parse(date).toLocal();
        return timeago.format(dateTime);
      } catch (e) {
        return date;
      }
    }
    return '';
  }
}

