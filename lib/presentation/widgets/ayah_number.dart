import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/arabic_utils.dart';

/// The small circle with the ayah number that closes every ayah.
class AyahNumber extends StatelessWidget {
  final int number;
  final double size;

  const AyahNumber({super.key, required this.number, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primaryDark, width: 1.5),
      ),
      child: Text(
        ArabicUtils.toArabicDigits(number),
        style: TextStyle(
          fontSize: size * 0.42,
          fontWeight: FontWeight.bold,
          color: AppColors.primaryDark,
        ),
      ),
    );
  }
}
