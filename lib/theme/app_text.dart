import 'package:flutter/material.dart';
import 'package:share_it/theme/app_colors.dart';

class AppText {
  static const title1 = TextStyle(
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.bold,
    color: AppColors.text,
  );

  static const title2 = TextStyle(
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w500,
    color: AppColors.text,
  );

  static const title3 = TextStyle(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.bold,
    color: AppColors.text,
  );

  static const body = TextStyle(
    fontSize: 16,
    height: 24 / 16,
    color: AppColors.text,
  );

  static const caption = TextStyle(
    fontSize: 12,
    height: 16 / 12,
    color: AppColors.neutral,
  );

  static const label = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.text,
  );

  static const price = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.text,
  );
  static const priceLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.text,
  );
}
