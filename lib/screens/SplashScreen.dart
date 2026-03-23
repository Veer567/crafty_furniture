import 'dart:async';
import 'package:crafty/core/constants/app_images.dart';
import 'package:crafty/core/constants/app_strings.dart';
import 'package:crafty/screens/DashboardScreen.dart';
import 'package:crafty/screens/OnboardingScreen.dart';
import 'package:crafty/theme/app_colors.dart';
import 'package:crafty/theme/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: constraints.maxWidth * 0.6,
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.asset(
                        AppImages.appIcon,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  SizedBox(height: 2.h),

                  Text(
                    AppStrings.appName,
                    style: AppTextStyle.titleMedium(context),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
