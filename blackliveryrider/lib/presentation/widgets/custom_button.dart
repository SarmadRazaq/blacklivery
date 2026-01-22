import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

enum ButtonVariant { main, icon, tripleIcon }

class CustomButton extends StatelessWidget {
  final String? text;
  final ButtonVariant variant;
  final VoidCallback? onTap;
  final IconData? icon;

  const CustomButton.main({
    super.key,
    required this.text,
    this.onTap,
  })  : variant = ButtonVariant.main,
        icon = null;

  const CustomButton.icon({
    super.key,
    required this.icon,
    this.onTap,
  })  : variant = ButtonVariant.icon,
        text = null;

  const CustomButton.tripleIcon({
    super.key,
    required this.icon,
    this.onTap,
  })  : variant = ButtonVariant.tripleIcon,
        text = null;

  @override
  Widget build(BuildContext context) {
    if (variant == ButtonVariant.main) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          height: 60,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.buttonBgPri,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: AppColors.brand100,
                offset: Offset(0, 40),
                blurRadius: 40,
                spreadRadius: -20,
              ),
            ],
          ),
          child: Center(
            child: Text(
              text!,
              style: AppTextStyles.buttonTxt,
            ),
          ),
        ),
      );
    } else if (variant == ButtonVariant.tripleIcon) {
      return SizedBox(
        width: 50,
        height: 50,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Center(
            child: SizedBox(
              width: 40,
              height: 24,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.centerRight,
                children: [
                  // 3 chevrons creating a "fast forward" effect
                  Positioned(
                    right: 24,
                    child: Opacity(
                      opacity: 0.1,
                      child: Icon(icon, size: 24, color: AppColors.txtSec),
                    ),
                  ),
                  Positioned(
                    right: 12,
                    child: Opacity(
                      opacity: 0.3,
                      child: Icon(icon, size: 24, color: AppColors.txtSec),
                    ),
                  ),
                  Icon(icon, size: 24, color: AppColors.txtSec),
                ],
              ),
            ),
          ),
        ),
      );
    } else {
      return SizedBox(
        width: 50,
        height: 50,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Center(
            child: Icon(
              icon,
              size: 24,
              color: AppColors.txtSec,
            ),
          ),
        ),
      );
    }
  }
}
