import 'package:flutter/material.dart';

/// Centralized color palette for the entire Jungle Juniors application.
/// No raw Color(0xFF...) values should appear in views, widgets, or data files.
class AppColors {
  AppColors._();

  // ===========================================================================
  // Primary Brand Palette
  // ===========================================================================
  static const Color jungleGreen = Color(0xFF2ECC71);
  static const Color jungleGreenDark = Color(0xFF219A52);
  static const Color jungleGreenDeep = Color(0xFF1E9B53);
  static const Color jungleGreenBright = Color(0xFF42E688);
  static const Color deepForest = Color(0xFF145A32);
  static const Color deepForestDark = Color(0xFF0B3B20);
  static const Color forestMid = Color(0xFF1B4D3E);

  static const Color sunshineYellow = Color(0xFFFFD93D);
  static const Color sunshineYellowLight = Color(0xFFFFEA75);
  static const Color sunshineYellowSoft = Color(0xFFFFE566);
  static const Color sunshineYellowDark = Color(0xFFE0A800);
  static const Color amberGold = Color(0xFFF39C12);
  static const Color amberGoldDark = Color(0xFFB77406);

  static const Color skyBlue = Color(0xFF5BC0EB);
  static const Color skyBlueLight = Color(0xFF7AD7F0);
  static const Color skyBlueBright = Color(0xFF4CC9F0);
  static const Color skyBlueDark = Color(0xFF2980B9);
  static const Color skyBlueDeep = Color(0xFF1B5B85);
  static const Color oceanBlue = Color(0xFF2D8AC4);
  static const Color royalBlue = Color(0xFF0984E3);
  static const Color royalBlueDark = Color(0xFF065294);
  static const Color navyBlueDark = Color(0xFF054B82);

  static const Color coralOrange = Color(0xFFFF914D);
  static const Color coralOrangeLight = Color(0xFFFFAE70);
  static const Color coralOrangeDark = Color(0xFFD96520);
  static const Color tangerine = Color(0xFFE06319);
  static const Color burntOrange = Color(0xFFA84308);
  static const Color rustOrange = Color(0xFFE66722);

  static const Color softCream = Color(0xFFFFF8E7);
  static const Color warmCream = Color(0xFFFFF0CE);
  static const Color mintCream = Color(0xFFEAF6EE);
  static const Color mintSuccess = Color(0xFFD4F8D3);
  static const Color activeCardTint = Color(0xFFEAFFF2);
  static const Color errorTint = Color(0xFFFFE0E0);

  // ===========================================================================
  // Extended Playful Palette
  // ===========================================================================
  static const Color berryPink = Color(0xFFFF6B9D);
  static const Color berryPinkDark = Color(0xFFD63B70);
  static const Color berryPinkDeep = Color(0xFF9E1F4B);
  static const Color rosePink = Color(0xFFFD79A8);
  static const Color magentaPink = Color(0xFFE84393);
  static const Color magentaPinkDark = Color(0xFF9E1F5B);
  static const Color magentaDeep = Color(0xFF8C1B53);
  static const Color pastelPink = Color(0xFFFFD6E8);
  static const Color blushCheek = Color(0xFFFF8FAB);

  static const Color orchidPurple = Color(0xFF9B59B6);
  static const Color orchidPurpleDark = Color(0xFF73328E);
  static const Color orchidPurpleDeep = Color(0xFF4D1D61);
  static const Color plumPurple = Color(0xFF5B2C6F);
  static const Color violetPurple = Color(0xFF8E44AD);
  static const Color lavenderSoft = Color(0xFFA29BFE);
  static const Color indigoBright = Color(0xFF6C5CE7);
  static const Color indigoDark = Color(0xFF4834D4);
  static const Color indigoDeep = Color(0xFF2D1E96);
  static const Color indigoNight = Color(0xFF3A2D99);
  static const Color indigoShadow = Color(0xFF4236A3);

  static const Color crimsonRed = Color(0xFFFF4757);
  static const Color crimsonRedDark = Color(0xFFC02938);
  static const Color coralRed = Color(0xFFFF6B6B);
  static const Color strawberryRed = Color(0xFFFF7675);
  static const Color rubyRed = Color(0xFFD63031);
  static const Color rubyRedDark = Color(0xFF961B1B);

  static const Color aquaTeal = Color(0xFF1ABC9C);
  static const Color aquaTealDark = Color(0xFF16A085);
  static const Color aquaTealDeep = Color(0xFF0E6655);
  static const Color emeraldMint = Color(0xFF00B894);
  static const Color emeraldMintDark = Color(0xFF00896B);
  static const Color emeraldMintDeep = Color(0xFF005945);
  static const Color seafoam = Color(0xFF55EFC4);
  static const Color seafoamDark = Color(0xFF00785E);
  static const Color cyanBright = Color(0xFF48CAE4);
  static const Color cyanMid = Color(0xFF0096C7);
  static const Color cyanDark = Color(0xFF005F7F);
  static const Color cyanIce = Color(0xFF00CEC9);
  static const Color diamondCyan = Color(0xFF00D2FF);
  static const Color pastelCyan = Color(0xFF74B9FF);

  static const Color leafLime = Color(0xFF8CE99A);
  static const Color leafMint = Color(0xFFA8E6CF);
  static const Color leafGreen = Color(0xFF7BED9F);
  static const Color leafSplash = Color(0xFF80ED99);
  static const Color cloverGreen = Color(0xFF27AE60);
  static const Color peachSunset = Color(0xFFFFE5A8);
  static const Color periwinkleTint = Color(0xFFD6E4FF);

  static const Color woodBrown = Color(0xFF8D5524);
  static const Color woodBrownDark = Color(0xFF5C3310);
  static const Color siennaBrown = Color(0xFFA0522D);
  static const Color pumpkinOrange = Color(0xFFD35400);
  static const Color mangoOrange = Color(0xFFFFB142);
  static const Color mangoOrangeMid = Color(0xFFCC8E35);
  static const Color mangoOrangeDark = Color(0xFF8C5D1B);
  static const Color marigold = Color(0xFFFFC312);
  static const Color tangerineBright = Color(0xFFFF9F1A);
  static const Color terracotta = Color(0xFFE17055);

  // ===========================================================================
  // Mascot Shading Colors
  // ===========================================================================
  static const Color lionManeLight = Color(0xFFFF9F43);
  static const Color lionManeDark = Color(0xFFC05600);
  static const Color lionEar = Color(0xFFFFCA58);
  static const Color lionFaceLight = Color(0xFFFFE07D);
  static const Color lionMuzzle = Color(0xFFFFF3C4);
  static const Color lionNose = Color(0xFF7B341E);

  static const Color monkeySkin = Color(0xFFFFD5B8);
  static const Color monkeyFace = Color(0xFFFFDFC4);
  static const Color monkeyFurLight = Color(0xFFA96B35);
  static const Color monkeyFurDark = Color(0xFF6B3C14);

  static const Color elephantEarLight = Color(0xFF9CD8FF);
  static const Color elephantEarDark = Color(0xFF4CA5E0);
  static const Color elephantBodyLight = Color(0xFFAEE2FF);
  static const Color elephantTrunk = Color(0xFF4BA8DF);

  static const Color parrotLight = Color(0xFF52E58E);
  static const Color frogLight = Color(0xFF63F09A);
  static const Color frogDark = Color(0xFF1F9D55);
  static const Color giraffeSpot = Color(0xFFC06C2B);
  static const Color giraffeMuzzle = Color(0xFFFFF4D2);
  static const Color mascotFeatureDark = Color(0xFF2D1E12);
  static const Color mascotPupil = Color(0xFF1F1610);

  // ===========================================================================
  // Neutrals & Surfaces
  // ===========================================================================
  static const Color textDark = Color(0xFF1C3824);
  static const Color textMuted = Color(0xFF4F6D58);
  static const Color charcoal = Color(0xFF2D3436);
  static const Color obsidian = Color(0xFF111415);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFFDFEFE);
  static const Color cloudGrey = Color(0xFFBDC3C7);
  static const Color cardWhite = pureWhite;
  static const Color softShadow = Color(0x33145A32);
  static const Color cardShadow = Color(0x2E145A32);
  static const Color subtleTrack = Color(0x33145A32);
  static const Color disabledLight = Color(0xFFE0E0E0);
  static const Color disabledMid = Color(0xFFBDBDBD);
  static const Color disabledDark = Color(0xFF9E9E9E);
  static const Color disabledDeep = Color(0xFF757575);
  static const Color disabledStroke = Color(0xFF616161);
  static const Color inkBlack = Color(0xDD000000);
  static const Color transparent = Colors.transparent;

  // ===========================================================================
  // Gradients & Sky Palettes
  // ===========================================================================
  static const List<Color> defaultSkyColors = [
    skyBlue,
    leafMint,
    softCream,
  ];

  static const List<Color> splashSkyColors = [
    skyBlueBright,
    leafSplash,
    softCream,
  ];

  static const List<Color> onboardingSky1 = [
    skyBlue,
    leafMint,
    softCream,
  ];

  static const List<Color> onboardingSky2 = [
    sunshineYellow,
    peachSunset,
    softCream,
  ];

  static const List<Color> onboardingSky3 = [
    lavenderSoft,
    periwinkleTint,
    softCream,
  ];

  static const List<Color> adventureMapSky = [
    skyBlueBright,
    leafLime,
    jungleGreen,
  ];

  static const List<Color> numbersSky = [
    peachSunset,
    leafMint,
    softCream,
  ];

  static const List<Color> colorsShapesSky = [
    pastelPink,
    leafMint,
    softCream,
  ];

  static const List<Color> rewardsSky = [
    sunshineYellowLight,
    leafMint,
    softCream,
  ];

  static const LinearGradient emeraldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [jungleGreenBright, jungleGreen, jungleGreenDeep],
  );

  static const LinearGradient sunGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [sunshineYellowLight, sunshineYellow, amberGold],
  );

  static const LinearGradient coralGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [coralOrangeLight, coralOrange, rustOrange],
  );

  static const LinearGradient oceanGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [skyBlueLight, skyBlue, oceanBlue],
  );

  static const LinearGradient purpleCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [lavenderSoft, indigoBright],
  );

  static const List<Color> hindiSky = [
    peachSunset,
    warmCream,
    softCream,
  ];

  static const LinearGradient hindiGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [marigold, coralOrange, rustOrange],
  );
}
