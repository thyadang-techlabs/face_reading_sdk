import 'package:face_reading_sdk/Data/face_reading_colors.dart';
import 'package:face_reading_sdk/Service/theme_check_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class FaceReadingMain extends StatefulWidget {
  const FaceReadingMain({super.key});

  @override
  State<FaceReadingMain> createState() => _FaceReadingMainState();
}

class _FaceReadingMainState extends State<FaceReadingMain> {
  @override
  Widget build(BuildContext context) {
    Color textColor = Color(0xFF1F2024);
    Color buttonColor = Color(0xFF1F2024);
    Color buttonTextColor = Color(0xFFFFFFFF);
    Color infoTextColor = Color(0xFFB1B4B6);

    final themes = Theme.of(context).colorScheme;
    textColor = themes.text01V2;
    buttonColor = themes.btnBV2;
    infoTextColor = themes.text05V2;

    buttonTextColor = themes.text10V2;
    if (ThemeCheckService().isDarkMode) {
      buttonTextColor = themes.text10SubV2;
    }

    return Column(
      children: [
        const SizedBox(height: 46),
        Center(
          child: Image.asset(
            "assets/face_reading/face_reading_main.png",
            width: 295,
            height: 335,
          ),
        ),
        const SizedBox(height: 42),
        Text(
          "얼굴에 담긴\n나의 성향과 운세",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: textColor,
            fontFamily: 'pretendard',
            fontSize: 26,
            fontWeight: FontWeight.w600,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          height: 48,
          width: 130,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: buttonColor,
          ),
          child: Center(
            child: Text(
              "지금 관상 보기",
              style: TextStyle(
                color: buttonTextColor,
                fontFamily: 'pretendard',
                fontWeight: FontWeight.w500,
                fontSize: 14,
                height: 1,
              ),
            ),
          ),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            "촬영·업로드한 사진은 서버에 저장되지 않고 수치화한 데이터만 서비스 편의를 위해 안전하게 보관해요.",
            style: TextStyle(
              fontFamily: 'pretendard',
              fontWeight: FontWeight.w300,
              fontSize: 12,
              height: 1.5,
              color: infoTextColor,
            ),
          ),
        ),
        const SizedBox(height: 50),
      ],
    );
  }
}
