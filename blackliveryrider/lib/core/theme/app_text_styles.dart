import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle get heading1 => GoogleFonts.poppins(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        height: 1.1,
        letterSpacing: -0.5,
      );

  static TextStyle get heading2 => GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        height: 1.2,
        letterSpacing: 0,
      );

  static TextStyle get heading3 => GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        height: 1.2,
        letterSpacing: 0,
      );

  static TextStyle get body => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.txtSec,
        height: 1.3,
        letterSpacing: 1,
      );

  static TextStyle get bodySmall => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.txtSec,
        height: 1.4,
        letterSpacing: 0.5,
      );

  static TextStyle get caption => GoogleFonts.poppins(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: AppColors.txtInactive,
        height: 1.4,
        letterSpacing: 0.3,
      );

  static TextStyle get inputText => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Colors.white,
        height: 1.4,
        letterSpacing: 0.3,
      );

  static TextStyle get inputHint => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.txtInactive,
        height: 1.4,
        letterSpacing: 0.3,
      );

  static TextStyle get tabActive => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        height: 1.2,
        letterSpacing: 0,
      );

  static TextStyle get tabInactive => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.txtInactive,
        height: 1.2,
        letterSpacing: 0,
      );

  static TextStyle get link => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        height: 1.4,
        letterSpacing: 0.3,
        decoration: TextDecoration.underline,
      );

  static TextStyle get buttonTxt => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.buttonTxtPri,
        height: 1.2,
        letterSpacing: 0,
      );

  static TextStyle get numPad => GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.w500,
        color: Colors.white,
        height: 1.2,
        letterSpacing: 0,
      );

  static TextStyle get otpText => GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        height: 1.2,
        letterSpacing: 8,
      );
}
