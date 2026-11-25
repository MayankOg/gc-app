import 'package:flutter/material.dart';

/// Exact color palette sampled from the DigiLocker reference screenshots.
abstract final class AppColors {
  // Splash gradient
  static const Color splashTop = Color(0xFF6C3CFF);
  static const Color splashMid = Color(0xFF5A30EF);
  static const Color splashBottom = Color(0xFF4628DB);

  // Curved deep-indigo headers (Home & Issued Documents)
  static const Color headerTop = Color(0xFF4123CF);
  static const Color headerBottom = Color(0xFF4424D3);
  static const Color headerPill = Color(0xFF8672E1);

  // Primary brand actions & Login header
  static const Color loginHeaderTop = Color(0xFF603AF4);
  static const Color primaryPurple = Color(0xFF623AF5);
  static const Color deepActionPurple = Color(0xFF3D0DF5);

  // Surfaces & tints
  static const Color promoLavender = Color(0xFFF2ECFF);
  static const Color promoLavenderBorder = Color(0xFFE7DCFF);
  static const Color searchTopTint = Color(0xFFC3D7FF);
  static const Color tileSurface = Color(0xFFF3F3F3);
  static const Color pageBg = Color(0xFFFAFAFA);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFECECEC);
  static const Color border = Color(0xFFE0E0E5);

  // Typography
  static const Color textPrimary = Color(0xFF1F1F29);
  static const Color textSecondary = Color(0xFF6E6E7A);
  static const Color textMuted = Color(0xFF8C8C98);

  // Brand accents
  static const Color umangOrange = Color(0xFFF58320);
  static const Color umangButtonOrange = Color(0xFFF37215);
  static const Color verifiedGreen = Color(0xFF2FA866);
  static const Color logoutRed = Color(0xFFE53935);
}
