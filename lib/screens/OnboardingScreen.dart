// lib/screens/onboarding_screen.dart

import 'package:crafty/screens/DashboardScreen.dart';
import 'package:crafty/theme/app_colors.dart';
import 'package:crafty/theme/app_text_style.dart';
import 'package:crafty/core/constants/app_data.dart';
import 'package:crafty/core/helpers/helper.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  //  Controls which page is currently shown
  final PageController _pageController = PageController();

  /*   PageController is the brain of the PageView
  It lets you:
    - Know which page is currently visible
    - Programmatically jump/animate to any page
    - Control animation speed and curve
  'final' because we create it once and never reassign it*/

  int _currentPage = 0;
  //Tracks which page index is showing right now


  /*When the screen is removed from memory, the PageController must be destroyed too,
   otherwise it keeps sitting in memory doing nothing —
   Always dispose controllers.*/
  @override
  void dispose() {
    _pageController.dispose(); //  Always dispose controllers
    super.dispose();
  }

  //  Go to next page or navigate to dashboard on last page
  void _onNextTap() {
    if (_currentPage < onboardingPages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _goToDashboard();
    }
  }

  void _goToDashboard() {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (context) => const Dashboard()));
  }

  @override
  Widget build(BuildContext context) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    double sp(double px) => ResponsiveHelpers.sp(context, px);
    bool isTablet = ResponsiveHelpers.isTablet(context); 

    final isLastPage = _currentPage == onboardingPages.length - 1;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Column(
          children: [
            //  PageView takes most of the screen
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingPages.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  final item = onboardingPages[index];
                  return onboardingPage(
                    context,
                    image: item['image']!,
                    title: item['title']!,
                  );
                },
              ),
            ),

            SizedBox(height: isTablet ? h(20) : h(40)),
            //  Dot indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingPages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: w(4)),
                  width: _currentPage == index ? w(16) : w(8),
                  //  active dot is wider
                  height: w(8),
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? AppColors.primary
                        : Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(w(4)),
                  ),
                ),
              ),
            ),

            SizedBox(height: h(32)),

            //  Bottom row — Skip + Next button OR Get Started
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w(24)),
              child: isLastPage
                  //  Last page — full width Get Started button
                  ? SizedBox(
                      width: isTablet ?w(200) :double.infinity,
                      height: h(52),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(w(50)),
                          ),
                          elevation: 0,
                        ),
                        onPressed: _goToDashboard,
                        child: Text(
                          'Get Started',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: sp(16),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  //  Other pages — Skip + arrow button
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Skip button
                        TextButton(
                          onPressed: _goToDashboard,
                          child: Text(
                            'Skip',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: sp(18),
                            ),
                          ),
                        ),

                        // Next arrow button
                        GestureDetector(
                          onTap: _onNextTap,
                          child: Container(
                            width: isTablet ? w( 40):w(52),
                            height:isTablet ? h( 40): h(52),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: Colors.white,
                              size: sp(20),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),

            SizedBox(height: h(24)),
          ],
        ),
      ),
    );
  }
}

//  Single page widget — keeps build method clean

Widget onboardingPage(
  BuildContext context, {
  required String image,
  required String title,
}) {
  double w(double px) => ResponsiveHelpers.w(context, px);
  double h(double px) => ResponsiveHelpers.h(context, px);
  bool isTablet = ResponsiveHelpers.isTablet(context);

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: w(24)),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        //  Circular image container
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey.shade300,
          ),
          child: ClipOval(child: Image.asset(image, fit: BoxFit.cover)),
        ),

        SizedBox(height: isTablet ? h(20): h(48)),

        // Title text
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTextStyle.headingMedium(context).copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}
