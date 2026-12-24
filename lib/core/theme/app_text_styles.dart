import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static const title1 = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w600,
    height: 36 / 34,
    letterSpacing: 0,
    color: AppColors.gray0,
  );

  static const body1 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 19.09375 / 16,
    letterSpacing: 0,
    color: AppColors.gray0,
  );

  static const body2 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 21 / 16,
    letterSpacing: 0,
    color: AppColors.gray0,
  );

  static const body3 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 16.70703125 / 14,
    letterSpacing: 0,
    color: AppColors.gray0,
  );
}
