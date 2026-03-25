import 'package:crafty/core/constants/app_images.dart';
import 'package:crafty/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

final List<Map<String, String>> specialOffers = [
  {
    'imagePath': AppImages.specialImg1,
    'title': AppStrings.discount25,
    'subtitle': AppStrings.specialSubtitle,
  },
  {
    'imagePath': AppImages.specialImg2,
    'title': AppStrings.discount35,
    'subtitle': AppStrings.specialSubtitle,
  },
  {
    'imagePath': AppImages.specialImg1,
    'title': AppStrings.discount25,
    'subtitle': AppStrings.specialSubtitle,
  },
  {
    'imagePath': AppImages.specialImg2,
    'title': AppStrings.discount35,
    'subtitle': AppStrings.specialSubtitle,
  },
];

final List<Map<String, dynamic>> categoryChipList = [
  {'categoryName': AppStrings.armchair, 'icon': Icons.chair},
  {'categoryName': AppStrings.sofa, 'icon': Icons.chair_outlined},
  {'categoryName': AppStrings.bed, 'icon': Icons.bed},
  {'categoryName': AppStrings.light, 'icon': Icons.lightbulb_circle_outlined},
];

final List<Map<String, String>> interestedList = [
  {
    'image': AppImages.interestedImg1,
    'name': AppStrings.interestedChair1,
    'seller': AppStrings.seller,
    'price': AppStrings.interestedPrice,
  },
  {
    'image': AppImages.interestedImg2,
    'name': AppStrings.interestedChair2,
    'seller': AppStrings.seller,
    'price': AppStrings.interestedPrice,
  },

];

final List<Map<String, String>> popularList = [
  {
    'image': AppImages.popularImg1,
    'title': AppStrings.popularChair1,
    'subtitle': AppStrings.popularSeller1,
    'price': AppStrings.popularPrice1,
  },
  {
    'image': AppImages.popularImg2,
    'title': AppStrings.popularChair1,
    'subtitle': AppStrings.popularSeller2,
    'price': AppStrings.popularPrice2,
  },
];
final List<Map<String, String>> onboardingPages = [
  {'image': AppImages.img1, 'title': AppStrings.text1},
  {'image': AppImages.img2, 'title': AppStrings.text2},
  {'image': AppImages.img3, 'title': AppStrings.text3},
];

final navItems = [
  {'icon': Icons.home, 'label': AppStrings.home},
  {'icon': Icons.favorite_border, 'label': AppStrings.favourite},
  {'icon': Icons.shopping_cart_outlined, 'label': AppStrings.shopping},
  {'icon': Icons.person_outline, 'label': AppStrings.profile},
];
