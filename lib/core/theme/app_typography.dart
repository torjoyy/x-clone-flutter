import 'package:material_ui/material_ui.dart';
import 'package:x/core/theme/app_colors.dart';

class AppTypography {
  AppTypography._();

  //Heading
  static const TextStyle heading = TextStyle(
    fontSize: 24, fontWeight: .w700, height: 32/24,
    color: AppColors.textPrimary,
  );

  //Title
  static const TextStyle title = TextStyle(
    fontSize: 18, fontWeight: .w600, height: 24/18,
    color: AppColors.textPrimary,
  );

  //Body
  static const TextStyle body = TextStyle(
    fontSize: 16, fontWeight: .w400, height: 24/16,
    color: AppColors.textPrimary,
  );

  //Caption
  static const TextStyle caption = TextStyle(
    fontSize: 13, fontWeight: .w400, height: 18/13,
    color: AppColors.textSecondary,
  );

  //Label
  static const TextStyle label = TextStyle(
    fontSize: 14, fontWeight: .w600, height: 20/14,
    color: AppColors.textPrimary,
  );
}