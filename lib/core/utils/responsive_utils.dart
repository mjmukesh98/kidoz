import 'package:flutter/material.dart';

class ResponsiveUtils {
  ResponsiveUtils._();

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 600;

  static int gridColumns(BuildContext context, {int mobile = 2, int tablet = 4}) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 900) return tablet + 1;
    if (width >= 600) return tablet;
    return mobile;
  }

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 900) return 36;
    if (width >= 600) return 24;
    return 16;
  }
}
