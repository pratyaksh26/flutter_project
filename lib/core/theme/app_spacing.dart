import 'package:material_ui/material_ui.dart';

/// Centralized spacing grid, component dimensions, and corner radii tokens.
abstract final class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double smMd = 12.0;
  static const double md = 16.0;
  static const double overlap = 20.0;
  static const double lg = 24.0;
  static const double xl = 32.0;

  // Component dimensions
  static const double borderThin = 1.0;
  static const double borderMedium = 1.5;
  static const double timelineConnectorWidth = 2.0;
  static const double timelineDotSize = 12.0;
  static const double unreadDotSize = 8.0;

  static const double iconXs = 16.0;
  static const double iconSm = 18.0;
  static const double iconMd = 22.0;
  static const double iconLg = 32.0;

  static const double avatarSm = 40.0;
  static const double avatarMd = 44.0;
  static const double avatarLg = 64.0;
  static const double brandIconBox = 64.0;
  static const double actionIconBox = 44.0;

  static const double searchFieldHeight = 44.0;
  static const double buttonHeight = 48.0;
  static const double dashboardHeaderHeight = 120.0;
  static const double tabIndicatorWeight = 2.5;
  static const double cardElevation = 2.0;
  static const double zeroElevation = 0.0;

  // Reusable EdgeInsets presets
  static const EdgeInsets screenPadding = EdgeInsets.all(md);
  static const EdgeInsets screenHorizontal = EdgeInsets.symmetric(
    horizontal: md,
  );
  static const EdgeInsets cardPadding = EdgeInsets.all(md);
  static const EdgeInsets pillPadding = EdgeInsets.symmetric(
    horizontal: smMd,
    vertical: xs,
  );
  static const EdgeInsets compactPillPadding = EdgeInsets.symmetric(
    horizontal: sm,
    vertical: xs,
  );
}

abstract final class AppRadii {
  static const double button = 8.0;
  static const double input = 8.0;
  static const double card = 12.0;
  static const double pill = 16.0;
  static const double brandBox = 16.0;
  static const double full = 999.0;

  static final BorderRadius cardBorder = BorderRadius.circular(card);
  static final BorderRadius inputBorder = BorderRadius.circular(input);
  static final BorderRadius buttonBorder = BorderRadius.circular(button);
  static final BorderRadius pillBorder = BorderRadius.circular(pill);
  static final BorderRadius brandBoxBorder = BorderRadius.circular(brandBox);
}
