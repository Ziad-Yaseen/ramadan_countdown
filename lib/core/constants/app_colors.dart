import 'package:material_ui/material_ui.dart';

abstract class AppColors {
  Color get kBackground;
  Color get kSurface;
  Color get kSurfaceVariant;
  Color get kAccent;
  Color get kOnAccent;
  Color get kTextPrimary;
  Color get kTextMuted;
  Color get kDivider;
  Color get kScrim;
}

class AppColorsDark extends AppColors {
  @override
  Color get kBackground => const Color(0xFF0E1630);
  @override
  Color get kSurface => const Color(0xFF182247);
  @override
  Color get kSurfaceVariant => const Color(0xFF2A3763);
  @override
  Color get kAccent => ConstColors.kGold;
  @override
  Color get kOnAccent => const Color(0xFF0E1630);
  @override
  Color get kTextPrimary => const Color(0xFFF6F1E4);
  @override
  Color get kTextMuted => const Color(0xFFA9B4D0);
  @override
  Color get kDivider => const Color(0xFF1E2A55);
  @override
  Color get kScrim => const Color(0xB8060A18);
}

class AppColorsLight extends AppColors {
  @override
  Color get kBackground => const Color(0xFFF7F2E7);
  @override
  Color get kSurface => const Color(0xFFFFFFFF);
  @override
  Color get kSurfaceVariant => const Color(0xFFE9E1CC);
  @override
  Color get kAccent => const Color(0xFF9A6A00);
  @override
  Color get kOnAccent => const Color(0xFFFFFFFF);
  @override
  Color get kTextPrimary => const Color(0xFF1B2A4A);
  @override
  Color get kTextMuted => const Color(0xFF5A6382);
  @override
  Color get kDivider => const Color(0xFFDCD3BC);
  @override
  Color get kScrim => const Color(0x99000000);
}

class ConstColors {
  static const Color kWhite = Color(0xFFFFFFFF);
  static const Color kTransparent = Colors.transparent;
  static const Color kGold = Color(0xFFF2C14E);
  static const Color kStar = Color(0xFFFFF6DC);
  static const Color kStarBright = Color(0xFFFFE9A0);
  static const Color kCream = Color(0xFFFFF0C4);
  static const Color kPink = Color(0xFFE86A8A);
  static const Color kTeal = Color(0xFF2E9C8A);
  static const Color kWindowLight = Color(0xFFFFC86B);
  static const Color kNightSilhouette = Color(0xFF0B1235);

  static const Color kLanternAmber = Color(0xFFFFB238);
  static const Color kBrassGold = Color(0xFFE9C168);
  static const Color kLanternGlow = Color(0xFFFFC45E);

  static const Color kBeforeRamadanSkyTop = Color(0xFF1B2A5C);
  static const Color kBeforeRamadanSkyBottom = Color(0xFF3F54A0);
  static const Color kBeforeRamadanCrescent = Color(0xFFF6D27A);
  static const Color kBeforeRamadanHillsFar = Color(0xFF27357A);
  static const Color kBeforeRamadanHillsNear = Color(0xFF141F4F);

  static const Color kWaqfatRamadanSkyTop = Color(0xFF2A1B5C);
  static const Color kWaqfatRamadanSkyBottom = Color(0xFF4B2F8A);
  static const Color kWaqfatRamadanBand = Color(0xFF1B1040);

  static const Color kFirstTenSkyTop = Color(0xFF2B2060);
  static const Color kFirstTenSkyBottom = Color(0xFFF0935A);
  static const Color kSunGlow = Color(0xFFFFB76B);
  static const Color kSun = Color(0xFFFFE29A);
  static const Color kBirds = Color(0xFFFFE0B0);
  static const Color kFirstTenHillsFar = Color(0xFF7B3F72);
  static const Color kFirstTenHillsNear = Color(0xFF42234F);
  static const Color kFirstTenSilhouette = Color(0xFF25143A);

  static const Color kMiddleTenSkyTop = Color(0xFF0F2350);
  static const Color kMiddleTenSkyBottom = Color(0xFF1F4C8C);
  static const Color kFullMoon = Color(0xFFFFF3CF);
  static const Color kMoonCrater = Color(0xFFD9C58F);
  static const Color kMiddleTenHillsFar = Color(0xFF16336A);
  static const Color kMiddleTenHillsNear = Color(0xFF0B1A40);
  static const Color kMiddleTenSilhouette = Color(0xFF071230);

  static const Color kLastTenSkyTop = Color(0xFF030718);
  static const Color kLastTenSkyBottom = Color(0xFF1D2F63);
  static const Color kQadrCrescent = Color(0xFFFFF0BC);
  static const Color kBeam = Color(0xFFFFF1C0);
  static const Color kLastTenMosque = Color(0xFF0A1433);
  static const Color kLastTenGround = Color(0xFF060C22);

  static const Color kRuyaSkyTop = Color(0xFF1E2A5A);
  static const Color kRuyaSkyBottom = Color(0xFFD9876A);
  static const Color kRuyaGlow = Color(0xFFFFC38A);
  static const Color kRuyaHillsFar = Color(0xFF3A2A64);
  static const Color kRuyaHillsNear = Color(0xFF1B1340);
  static const Color kRuyaSilhouette = Color(0xFF120C30);

  static const Color kWaqfatFitrSkyTop = Color(0xFF2B1A5C);
  static const Color kWaqfatFitrSkyBottom = Color(0xFFE58A5A);
  static const Color kWaqfatFitrHillsFar = Color(0xFF7A3E78);
  static const Color kWaqfatFitrHillsNear = Color(0xFF3E2152);
  static const Color kWaqfatFitrSilhouette = Color(0xFF22123A);

  static const Color kEidFitrSkyTop = Color(0xFFFBEFD0);
  static const Color kEidFitrSkyBottom = Color(0xFFF5D79A);
  static const Color kConfettiNavy = Color(0xFF17233F);
  static const Color kCookieBrown = Color(0xFFB9793A);
  static const Color kEidFitrCrescent = Color(0xFFC9922F);
  static const Color kPlateRim = Color(0xFFC9A24B);
  static const Color kKahkBody = Color(0xFFE0A85F);
  static const Color kKahkTop = Color(0xFFF1C77F);

  static const Color kBeforeAdhaSkyTop = Color(0xFF0E4B45);
  static const Color kBeforeAdhaSkyBottom = Color(0xFFE8C07A);
  static const Color kSand = Color(0xFFE9D6A8);
  static const Color kMinaret = Color(0xFFEFE6D2);
  static const Color kKaabaFront = Color(0xFF1A1B21);
  static const Color kKaabaSide = Color(0xFF0A0B0E);
  static const Color kKaabaTop = Color(0xFF2D2F37);
  static const Color kKaabaBandSide = Color(0xFFB88A22);

  static const Color kArafahSkyTop = Color(0xFF5A6FA0);
  static const Color kArafahSkyBottom = Color(0xFFF3B873);
  static const Color kArafahSun = Color(0xFFFFF0C0);
  static const Color kFarMountains = Color(0xFFC98F7A);
  static const Color kMountain = Color(0xFFB07848);
  static const Color kMountainShade = Color(0xFF7A4B2B);
  static const Color kObelisk = Color(0xFFFFFDF6);
  static const Color kArafahGround = Color(0xFF5B3824);

  static const Color kEidAdhaSkyTop = Color(0xFF1F7A5E);
  static const Color kEidAdhaSkyBottom = Color(0xFFBFE3C8);
  static const Color kEidAdhaHillsFar = Color(0xFF2F9A74);
  static const Color kEidAdhaHillsNear = Color(0xFF1C6B52);
  static const Color kGroundShadow = Color(0xFF0E3B32);
  static const Color kSheepLeg = Color(0xFF4A382E);
  static const Color kWool = Color(0xFFFBF6E8);
  static const Color kSheepHead = Color(0xFF5B463A);
  static const Color kHorn = Color(0xFFE7D3A8);
  static const Color kSheepEye = Color(0xFF17100C);
}
