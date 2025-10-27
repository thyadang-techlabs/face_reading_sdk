import 'package:flutter/material.dart';

extension FaceReadingColors on ColorScheme {
  // BG
  Color get mainBg => brightness == Brightness.light
      ? const Color(0xFFF4F7FE)
      : const Color(0xFF171819);
  Color get subBg01 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF232527);
  Color get subBg02 => brightness == Brightness.light
      ? const Color(0xFFF8F8F8)
      : const Color(0xFF2B2E31);
  Color get subBg03 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF0D0E0F);
  Color get subBg04 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF171819);
  Color get subBg05 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF2B2E31); //black -> 43,46, 49

  Color get sujuBg => brightness == Brightness.light
      ? const Color(0xFFF4F7FE)
      : const Color(0xFF2B2E31);
  Color get sujuBg3 => brightness == Brightness.light
      ? const Color(0xFFF4F7FE)
      : const Color(0xFF232527);
  Color get sujuBg6 => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFF373940);
  Color get sujuBg7 => brightness == Brightness.light
      ? const Color(0xFFBCC3D3)
      : const Color(0xFF676F76);
  // Point Color
  Color get pointColor01 => const Color(0xFFFFF854);
  Color get pointColor02 => const Color(0xFF20DEE5);
  Color get underLine2 => const Color(0xFFFCEC6F);
  Color get underLine3 => const Color(0xFFEAEEF7);
  Color get sujuBg2 => const Color(0xFFF4F7FE);

  Color get pointColor03 => brightness == Brightness.light
      ? const Color(0xFF3448FF)
      : const Color(0xFF9FA9FF);
  Color get pointColor04 => const Color(0xFFF7F061);
  Color get pointColor05 => const Color(0xFF3448FF);
  Color get pointColor06 => brightness == Brightness.light
      ? const Color(0xFFF72B3A)
      : const Color(0xFFFB959D);

  Color get rating_bar_bg => brightness == Brightness.light
      ? const Color(0xFFDFE5F0)
      : const Color(0xFF404040);

  Color get notiSuccess => const Color(0xFF4CC736);
  // Text
  //250 250 250 => 0xFFFAFAFA
  Color get mainText => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFFFAFAFA);
  Color get mainText02 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF1F2024);
  Color get mainText02Alpha => brightness == Brightness.light
      ? const Color(0x33FFFFFF)
      : const Color(0x331F2024);
  Color get mainText03 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFFFAFAFA);
  Color get subText01 => brightness == Brightness.light
      ? const Color(0xFF818C9A)
      : const Color(0xFFB4BDC6);
  Color get subText02 => brightness == Brightness.light
      ? const Color(0xFFBCC3D3)
      : const Color(0xFF676F76);
  Color get subText03 => brightness == Brightness.light
      ? const Color(0xFF818C9A)
      : const Color(0xFF676F76);

  // Line
  Color get underLine => brightness == Brightness.light
      ? const Color(0xFFFFF854)
      : const Color(0x00FFF854);
  Color get line01 => brightness == Brightness.light
      ? const Color(0xFFE4E9F4)
      : const Color(0xFF2A2C2E);
  Color get line02 => brightness == Brightness.light
      ? const Color(0xFFE4E9F4)
      : const Color(0xFF33363B);
  Color get line03 => brightness == Brightness.light
      ? const Color(0xFFBCC3D3)
      : const Color(0xFF676F76);
  Color get line04 => const Color(0xFF383C41);
  Color get line05 => brightness == Brightness.light
      ? const Color(0xFFEAEEF7)
      : const Color(0xFF33363B);
  Color get line06 => brightness == Brightness.light
      ? const Color(0xFFE4E9F4)
      : const Color(0xFF424549);

  // Button
  Color get secondButton => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFFFFFFFF);
  Color get thirdButton => brightness == Brightness.light
      ? const Color(0xFFE9EBF4)
      : const Color(0xFF404040);
  Color get thirdButtonAlpah => brightness == Brightness.light
      ? const Color(0x1AE9EBF4)
      : const Color(0xD404040);
  Color get fourthButton => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFF2B2E31);
  Color get buttonText01 => const Color(0xFF1F2024);
  Color get buttonText02 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF1F2024);
  Color get buttonText03 => brightness == Brightness.light
      ? const Color(0xFFBCC3D3)
      : const Color(0xFF5D5D5D);
  Color get buttonText04 => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFF676F76);

  // Five elements
  Color get graphRed => const Color(0xFFFC4A44);
  Color get textRed => const Color(0xFFFC4A44);
  Color get graphGreen => const Color(0xFF6DD658);
  Color get textGreen => const Color(0xFFEEF8C1);
  Color get graphBlue => const Color(0xFF27AEE0);
  Color get textBlue => const Color(0xFFA4E5F8);
  Color get graphOrange => const Color(0xFFFFA121);
  Color get textOrange => const Color(0xFFFFCD89);
  Color get graphPurple => const Color(0xFF575E8D);
  Color get textPurple => const Color(0xFFAFB5E5);
  Color get contentErrorNoti => const Color(0xFFF72B3A);
  Color get contentErrorNoti2 => const Color(0xFFFB959D);

  // Text on Image
  Color get imageText => const Color(0xFFF2F2F2);

  // 추가 된 Color (점신몰)
  Color get uiYellow => const Color(0xFFF7F061);
  Color get bgF4 => const Color(0xFFF4F4F4);
  Color get white => const Color(0xFFFFFFFF);
  Color get yellow => const Color(0xFFFAF350);
  Color get mainButton => const Color(0xFFFFF854);
  Color get uiBlack => const Color(0xFF1F2024);
  // Color get uiWhite => const Color(0xFF1F2024);
  Color get tokenBlack => const Color(0xFF1F2024);
  Color get tokenPrimary => const Color(0xFFFFEF00);

  Color get uiBlackButton => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFFFFFFFF);
  Color get boxShadow => const Color(0x0C525974);

  Color get gray01 => brightness == Brightness.light
      ? const Color(0xFFF8F8F8)
      : const Color(0xFF232527);
  Color get gray02 => brightness == Brightness.light
      ? const Color(0xFFF2F2F2)
      : const Color(0xFF33363B);
  Color get gray03 => brightness == Brightness.light
      ? const Color(0xFFE7E8E8)
      : const Color(0xFF33363B);
  Color get gray04 => brightness == Brightness.light
      ? const Color(0xFFDCDDDE)
      : const Color(0xFF676F76);
  Color get gray05 => brightness == Brightness.light
      ? const Color(0xFFC7C9CA)
      : const Color(0xFF676F76);
  Color get gray06 => const Color(0xFFB1B4B6);
  Color get gray07 => const Color(0xFF939699);
  Color get gray14 => const Color(0xFF171819);
  Color get gray13 => const Color(0xFF232527);
  Color get gray12 => const Color(0xFF383c41);

  Color get gutter01 => brightness == Brightness.light
      ? const Color(0xFFF9F9F9)
      : const Color(0xFF1F2123);
  Color get gutter02 => brightness == Brightness.light
      ? const Color(0xFFF4F4F4)
      : const Color(0xFF27292C);

  Color get layer01 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF353738);

  // 추가 된 Color (타로)
  Color get uiWhite => const Color(0xFFFFFFFF);

  //추가된 Color (상담)
  Color get newTypeNew => brightness == Brightness.light
      ? const Color(0xFF589CF2)
      : const Color(0xFF589CF2);
  Color get newTypeAlpha => brightness == Brightness.light
      ? const Color(0x17589CF2)
      : const Color(0x17589CF2);
  Color get menuIdColor01 => brightness == Brightness.light
      ? const Color(0xFFB55CED)
      : const Color(0xFFB55CED);
  Color get menuIdColor02 => brightness == Brightness.light
      ? const Color(0xFF25B019)
      : const Color(0xFF25B019);
  Color get menuIdColor03 => brightness == Brightness.light
      ? const Color(0xFFFFA632)
      : const Color(0xFFFFA632);
  Color get menuIdColor04 => brightness == Brightness.light
      ? const Color(0xFFF16A6A)
      : const Color(0xFFF16A6A);

  Color get menuIdPopularColor01 => brightness == Brightness.light
      ? const Color(0xFF8B4AB4)
      : const Color(0xFF8B4AB4);
  Color get menuIdPopularColor02 => brightness == Brightness.light
      ? const Color(0xFF318F29)
      : const Color(0xFF318F29);
  Color get menuIdPopularColor03 => brightness == Brightness.light
      ? const Color(0xFFA67A00)
      : const Color(0xFFA67A00);
  Color get menuIdPopularColor04 => brightness == Brightness.light
      ? const Color(0xFFD15F5F)
      : const Color(0xFFD15F5F);

  Color get menuIdPopularBgColor01 => brightness == Brightness.light
      ? const Color(0xFFF3E1FF)
      : const Color(0xFFF3E1FF);
  Color get menuIdPopularBgColor02 => brightness == Brightness.light
      ? const Color(0xFFDAF2D8)
      : const Color(0xFFDAF2D8);
  Color get menuIdPopularBgColor03 => brightness == Brightness.light
      ? const Color(0xFFFEE59F)
      : const Color(0xFFFEE59F);
  Color get menuIdPopularBgColor04 => brightness == Brightness.light
      ? const Color(0xFFFFE4E4)
      : const Color(0xFFFFE4E4);
}

extension CustomColorSchemeV2 on ColorScheme {
  // 영역 구분용, 커뮤니티, 만세력 프로젝트부터 해당 컬러스킴 사용하여 작업

  // Background
  Color get bg01V2 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF232527);
  Color get bg02V2 => const Color(0xFF1F2024);
  Color get bg03V2 => brightness == Brightness.light
      ? const Color(0xFFF8F8F8)
      : const Color(0xFF171819);

  // UI
  Color get ui01V2 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF353738);
  Color get ui02V2 => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFFFFFFFF);
  Color get ui03V2 => brightness == Brightness.light
      ? const Color(0xFFF2F2F2)
      : const Color(0xFF33363B);
  Color get ui04V2 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF171819);

  // Text
  Color get text01V2 => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFFFAFAFA);
  Color get text01Sub2V2 => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFF1F2024);
  Color get text02V2 => brightness == Brightness.light
      ? const Color(0xFF575B5F)
      : const Color(0xFFEBEBEB);
  Color get text03V2 => brightness == Brightness.light
      ? const Color(0xFF7C8388)
      : const Color(0xFFCCCFD1);
  Color get text04V2 => brightness == Brightness.light
      ? const Color(0xFF939699)
      : const Color(0xFFA9ADB1);
  Color get text05V2 => brightness == Brightness.light
      ? const Color(0xFFB1B4B6)
      : const Color(0xFF676F76);
  Color get text10SubV2 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFFFAFAFA);
  Color get text10V2 => brightness == Brightness.light
      ? const Color(0xFFFFFFFF)
      : const Color(0xFF1F2024); // text10_2 → text10SubV2

  // Line
  Color get lineDefaultV2 => brightness == Brightness.light
      ? const Color(0xFFF2F2F2)
      : const Color(0xFF33363B);
  Color get lineDottedV2 => brightness == Brightness.light
      ? const Color(0xFFB1B4B6)
      : const Color(0xFF575757);
  Color get lineGutterV2 => brightness == Brightness.light
      ? const Color(0xFFF2F2F2)
      : const Color(0xFF27292C);
  Color get lineDividerV2 => brightness == Brightness.light
      ? const Color(0xFFD6D6D6)
      : const Color(0xFF3F3F3F);

  // Button
  Color get btnBV2 => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFF2B2E31);
  Color get btnYV2 => const Color(0xFFFFEF00);
  Color get btnGV2 => brightness == Brightness.light
      ? const Color(0xFFE7E8E8)
      : const Color(0xFF676F76);
  Color get btnGV2SubV2 => brightness == Brightness.light
      ? const Color(0xFFE7E8E8)
      : const Color(0xFF050505);

  Color get btnWLineV2 => const Color(0xFFFFFFFF);
  Color get btnBLineV2 => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFF383C41);
  Color get iconColorV2 => brightness == Brightness.light
      ? const Color(0xFF1F2024)
      : const Color(0xFFFAFAFA);
  Color get btnGLineV2 => brightness == Brightness.light
      ? const Color(0x331F2024)
      : const Color(0xFFFFFFFF);

  // Common
  Color get yellowV2 => const Color(0xFFFFEF00);
  Color get redV2 => const Color(0xFFF72B3A);
  Color get blueV2 => brightness == Brightness.light
      ? const Color(0xFF3448FF)
      : const Color(0xFF7482FF);
  Color get redSub1V2 => const Color(0xFFFF3B2F);

  Color get faceReadingMain => const Color(0xFFE8FF4D);
}
