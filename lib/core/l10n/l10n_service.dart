import 'package:flutter/material.dart';

import '../../l10n/arb/app_localizations.dart';
import '../../utils/routes/app_routes.dart';

class L10n {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  /// Global getter for localization without context
  static AppLocalizations get tr {
    final context = AppRouter.navigatorKey.currentContext;
    if (context == null) {
      throw Exception(
        "Navigator context is null. Ensure navigatorKey is assigned in MaterialApp.",
      );
    }
    return AppLocalizations.of(context)!;
  }
}
