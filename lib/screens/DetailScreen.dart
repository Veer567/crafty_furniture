import 'package:crafty/core/constants/app_images.dart';
import 'package:crafty/core/constants/app_strings.dart';
import 'package:crafty/theme/app_colors.dart';
import 'package:crafty/theme/app_text_style.dart';
import 'package:crafty/core/helpers/helper.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String image;
  final String name;
  final String price;

  const DetailScreen({
    super.key,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    double sp(double px) => ResponsiveHelpers.sp(context, px);
    bool isTablet = ResponsiveHelpers.isTablet(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: SafeArea(
        child: Padding(
          padding: ResponsiveHelpers.screenPadding(context),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    //back arrow icon
                    Container(
                      padding: EdgeInsets.all(sp(10)),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.white,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop(MaterialPageRoute);
                        },
                        child: Image.asset(
                          AppImages.backArrow,
                          width: sp(20),
                          height: sp(20),
                        ),
                      ),
                    ),

                    //favourite icon
                    Container(
                      padding: EdgeInsets.all(sp(10)),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.white,
                      ),
                      child: Image.asset(
                        AppImages.favourite,
                        width: sp(20),
                        height: sp(20),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: h(8)),

                //Product image
                Align(
                  alignment: .center,
                  child: productImage(context, image: image),
                ),
                SizedBox(height: h(24)),

                //title + price
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(name, style: AppTextStyle.headingLarge(context)),
                    Text(price, style: AppTextStyle.price(context)),
                  ],
                ),
                SizedBox(height: h(24)),

                //meta-data
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              AppImages.persons,
                              height: h(22),
                              width: w(22),
                            ),
                            SizedBox(width: w(4)),
                            Text(
                              AppStrings.seen,
                              style: AppTextStyle.subtitleText(context),
                            ),
                            SizedBox(width: w(8)),

                            Image.asset(
                              AppImages.liked,
                              height: h(22),
                              width: w(22),
                            ),
                            SizedBox(width: w(4)),
                            Text(
                              AppStrings.liked,
                              style: AppTextStyle.subtitleText(context),
                            ),
                          ],
                        ),
                        SizedBox(height: h(12)),
                        Image.asset(AppImages.stars),
                      ],
                    ),

                    // liked images
                    Row(
                      mainAxisAlignment: .center,
                      crossAxisAlignment: .center,
                      children: [
                        Stack(
                          clipBehavior: .none,
                          children: [
                            Image.asset(
                              AppImages.no24,
                              height: h(30),
                              width: w(30),
                            ),
                            Positioned(
                              right: 20,
                              child: Image.asset(AppImages.person2,
                                  height: h(30),
                                  width: w(30)),
                            ),
                            Positioned(
                              right: 40,
                              child: Image.asset(AppImages.person1,
                                  height: h(30),
                                  width: w(30)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: h(24)),

                //Description
                Text(
                  AppStrings.description,
                  style: AppTextStyle.headingMedium(
                    context,
                  ).copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: h(8)),

                //DescriptionText
                Text(
                  AppStrings.descriptionText,
                  style: AppTextStyle.subtitleText(context),
                ),
                SizedBox(height: h(21)),

                //Cart card
                Container(
                  padding: EdgeInsets.symmetric(vertical: sp(24)),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(sp(3)),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.black.withValues(alpha: 0.2),
                            ),
                            child: Icon(Icons.horizontal_rule, size: sp(20)),
                          ),

                          SizedBox(width: w(8)),

                          Text('04', style: AppTextStyle.subtitleText(context)),

                          SizedBox(width: w(8)),

                          Container(
                            padding: EdgeInsets.all(sp(3)),

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: AppColors.primary,
                            ),
                            child: Icon(
                              Icons.add,
                              color: AppColors.white,
                              size: sp(20),
                            ),
                          ),
                          Spacer(),

                          Text(
                            'Total : $price',
                            style: AppTextStyle.titleText(context),
                          ),
                        ],
                      ),

                      SizedBox(height: h(16)),

                      SizedBox(
                        width: isTablet ? .maxFinite: double.infinity,
                        height: h(52),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            backgroundColor: AppColors.primary,
                          ),
                          onPressed: () {},
                          label: Text(
                            'Add to Cart',
                            style: AppTextStyle.titleSmall(context),
                          ),
                          icon: Icon(Icons.shopping_cart, color : AppColors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

            ),
          ),
        ),
      ),
    );
  }
}


//Product Card Widget
Widget productImage(BuildContext context, {required String image}) {
  double w(double px) => ResponsiveHelpers.w(context, px);
  double h(double px) => ResponsiveHelpers.h(context, px);

  return Container(
    width: w(311),
    height: h(236),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(w(24))),
    child: Stack(
      clipBehavior: Clip.none,
      alignment: .center,
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(w(24)),
            child: Hero(
              tag: image,
                child: Image.asset(image, fit: BoxFit.contain)),
          ),
        ),
        Positioned(bottom: h(-1), child: Image.asset(AppImages.ellipse)),
        Positioned(
          bottom: h(-12),
          child: GestureDetector(child: Image.asset(AppImages.rotate)),
        ),
      ],
    ),
  );
}
