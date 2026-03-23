import 'package:crafty/core/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'app_colors.dart';

class AppTextStyle {
  AppTextStyle._();

  static  TextStyle titleText(BuildContext context) => TextStyle(
    color: AppColors.Text,
    fontFamily: 'Switzer',
    fontSize: 16.sp,//ResponsiveHelpers.sp(context, 16),
    fontWeight: FontWeight.bold,
  );

  static  TextStyle highlightedPrice (BuildContext context) => TextStyle(
    color: AppColors.orange,
    fontFamily: 'Switzer',
    fontSize:15.sp//ResponsiveHelpers.sp(context, 16),
  );
  static  TextStyle viewAll (BuildContext context) => TextStyle(
    color: AppColors.orange,
    fontFamily: 'Switzer',
    fontSize:13.sp//ResponsiveHelpers.sp(context, 13),
  );
  static  TextStyle subtitleText(BuildContext context) => TextStyle(
    color: AppColors.subText,
    fontFamily: 'Switzer',
    fontSize:15.sp//ResponsiveHelpers.sp(context, 13),
  );
  static  TextStyle titleMedium (BuildContext context) => TextStyle(
    color: Colors.white,
    fontFamily: 'Switzer',
    fontWeight: FontWeight.w600,
    fontSize:17.sp //ResponsiveHelpers.sp(context, 20 ),
  );
  static  TextStyle titleSmall (BuildContext context) => TextStyle(
    color: Colors.white,
    fontFamily: 'Switzer',
    fontSize:13.sp//ResponsiveHelpers.sp(context, 13 ),
  );
  static  TextStyle headingMedium(BuildContext context) => TextStyle(
    color: Colors.black,
    fontFamily: 'Switzer',
    height: 1.4,
    fontSize:16.sp//ResponsiveHelpers.sp(context, 20 ),
  );
  static  TextStyle headingLarge(BuildContext context) => TextStyle(
    color: Colors.black,
    fontFamily: 'Switzer',
    height: 1.4,
    fontWeight: FontWeight.bold,
    fontSize:20.sp//ResponsiveHelpers.sp(context, 24 ),
  );
  static  TextStyle price (BuildContext context) => TextStyle(
    color: AppColors.orange,
    fontFamily: 'Switzer',
    fontWeight: FontWeight.bold,
    fontSize:20.sp//ResponsiveHelpers.sp(context, 24),
  );


}
