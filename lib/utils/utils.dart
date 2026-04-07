import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/enum.dart';

class OrderUtils {
  static OrderStatus getStatusValue(String? status) {
    if (status == null) return OrderStatus.pending;
    return OrderStatus.values.firstWhere(
      (e) => e.name.toLowerCase() == status.replaceAll('_', '').toLowerCase(),
      orElse: () => OrderStatus.pending,
    );
  }

  static Color getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.active:
      case OrderStatus.completed:
      case OrderStatus.accepted:
      case OrderStatus.inDelivery:
        return AppColor.greenText.withAlpha((0.1 * 255).round());
      case OrderStatus.pending:
        return AppColor.texthighlight.withAlpha((0.1 * 255).round());
      case OrderStatus.cancelled:
      case OrderStatus.expired:
        return AppColor.redIcon.withAlpha((0.1 * 255).round());
    }
  }

  static Color getStatusTextColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.active:
      case OrderStatus.completed:
      case OrderStatus.accepted:
      case OrderStatus.inDelivery:
        return AppColor.greenText;
      case OrderStatus.pending:
        return AppColor.texthighlight;
      case OrderStatus.cancelled:
      case OrderStatus.expired:
        return AppColor.redIcon;
    }
  }

  static String getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return L10n.tr.pending;
      case OrderStatus.active:
      case OrderStatus.accepted:
        return L10n.tr.accepted;
      case OrderStatus.inDelivery:
        return L10n.tr.inDelivery;
      case OrderStatus.completed:
        return L10n.tr.completed;
      case OrderStatus.cancelled:
        return L10n.tr.cancelled;
      case OrderStatus.expired:
        return L10n.tr.expired;
    }
  }
}

class OrderDetailUtils {
  static OrderLocationStatus getEnumStatus(String? status) {
    if (status == null) return OrderLocationStatus.pending;
    return OrderLocationStatus.values.firstWhere(
      (e) => e.name.toLowerCase() == status.toLowerCase(),
      orElse: () => OrderLocationStatus.pending,
    );
  }

  static bool isHighlightColor(String? status) {
    final enumStatus = getEnumStatus(status);
    return enumStatus == OrderLocationStatus.pending ||
        enumStatus == OrderLocationStatus.loading;
  }

  static String getStatusTitle(String? status) {
    final enumStatus = getEnumStatus(status);
    switch (enumStatus) {
      case OrderLocationStatus.pending:
        return L10n.tr.pending;
      case OrderLocationStatus.loading:
        return L10n.tr.loading;
      case OrderLocationStatus.pickup:
        return L10n.tr.pickUp;
      case OrderLocationStatus.delivered:
        return L10n.tr.deliver;
      case OrderLocationStatus.completed:
        return L10n.tr.completed;
      default:
        return (status ?? '').capitalizeFirst ?? status ?? '';
    }
  }
}





class ColorUtils {
  static BookingTripsStatus getStatusValue(String? status) {
    if (status == null) return BookingTripsStatus.pending;
    return BookingTripsStatus.values.firstWhere(
      (e) => e.name.toLowerCase() == status.replaceAll('_', '').toLowerCase(),
      orElse: () => BookingTripsStatus.pending,
    );
  }

  static Color getTripStatusColor(BookingTripsStatus status) {
    switch (status) {
      case BookingTripsStatus.pending:
      case BookingTripsStatus.scheduled:
        return AppColor.hightlightIcon;
      case BookingTripsStatus.completed:
        return AppColor.greenText;
      case BookingTripsStatus.cancel:
      case BookingTripsStatus.cancelled:
        return AppColor.redIcon;
      case BookingTripsStatus.arrived:
        return AppColor.primaryColor1;
      default:
        return AppColor.hightlightIcon;
    }
  }

  static TripEnums getTripLocationStatusValue(String? status) {
    if (status == null) return TripEnums.pending;
    return TripEnums.values.firstWhere(
      (e) => e.name.toLowerCase() == status.replaceAll('_', '').toLowerCase(),
      orElse: () => TripEnums.pending,
    );
  }

  static Color getTripLocationStatusColor(TripEnums status) {
    switch (status) {
      case TripEnums.pending:
        return AppColor.hightlightIcon;
      case TripEnums.arrived:
        return AppColor.primaryColor1;
      case TripEnums.completed:
        return AppColor.greenText;
      case TripEnums.cancel:
      case TripEnums.cancelled:
        return AppColor.redIcon;
      default:
        return AppColor.hightlightIcon;
    }
  }
}

class TripEnumUtils {
  static TripEnums getTripEnum(String? status) {
    if (status == null) return TripEnums.pending;
    final normalized = status.toLowerCase();
    if (normalized.contains('pending')) return TripEnums.pending;
    if (normalized.contains('arrived')) return TripEnums.arrived;
    if (normalized.contains('completed')) return TripEnums.completed;
    if (normalized.contains('cancel')) return TripEnums.cancel;
    return TripEnums.pending;
  }
}
