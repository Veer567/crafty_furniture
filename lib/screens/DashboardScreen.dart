import 'package:crafty/core/app_images.dart';
import 'package:crafty/core/app_strings.dart';
import 'package:crafty/screens/DetailScreen.dart';
import 'package:crafty/theme/app_colors.dart';
import 'package:crafty/theme/app_text_style.dart';
import 'package:crafty/utils/app_data.dart';
import 'package:crafty/utils/helper.dart';
import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _selectedCategoryIndex = 0;
  int _selectedNavIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    double sp(double px) => ResponsiveHelpers.sp(context, px);
    bool isTablet = ResponsiveHelpers.isTablet(context);

    return Scaffold(
      key: _scaffoldKey,
      //  attach key

      // Drawer only on tablet
      drawer: ResponsiveHelpers.isTablet(context)
          ? _buildDrawer(context)
          : null,

      // BottomNavBar only on phone
      bottomNavigationBar: ResponsiveHelpers.isTablet(context)
          ? null
          : BottomAppBar(
              shape: const CircularNotchedRectangle(),
              notchMargin: 8,
              color: Colors.white,
              elevation: 8,
              height: h(65),
              padding: EdgeInsets.zero,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    context,
                    icon: Icons.home,
                    label: AppStrings.home,
                    isSelected: _selectedNavIndex == 0,
                    onTap: () => setState(() => _selectedNavIndex = 0),
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.favorite_border,
                    label: AppStrings.favourite,
                    isSelected: _selectedNavIndex == 1,
                    onTap: () => setState(() => _selectedNavIndex = 1),
                  ),
                  SizedBox(width: w(45)),
                  _buildNavItem(
                    context,
                    icon: Icons.shopping_cart_outlined,
                    label: AppStrings.shopping,
                    isSelected: _selectedNavIndex == 2,
                    onTap: () => setState(() => _selectedNavIndex = 2),
                  ),
                  _buildNavItem(
                    context,
                    icon: Icons.person_outline,
                    label: AppStrings.profile,
                    isSelected: _selectedNavIndex == 3,
                    onTap: () => setState(() => _selectedNavIndex = 3),
                  ),
                ],
              ),
            ),

      floatingActionButton: ResponsiveHelpers.isTablet(context)
          ? null
          : FloatingActionButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(sp(30)),
              ),
              backgroundColor: AppColors.primary,
              onPressed: () {},
              child: const Icon(
                Icons.remove_red_eye_outlined,
                color: Colors.white,
              ),
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      body: SafeArea(
        child: Column(
          children: [
            if (ResponsiveHelpers.isTablet(context))
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w(16),
                  vertical: h(12),
                ),
                child: Row(
                  children: [
                    //  Hamburger button opens drawer
                    IconButton(
                      onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                      icon: Icon(Icons.menu, size: sp(24)),
                    ),
                    SizedBox(width: w(12)),
                    Text('Crafty', style: AppTextStyle.titleText(context)),
                  ],
                ),
              ),
            Expanded(
              child: Padding(
                padding: ResponsiveHelpers.screenPadding(context),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Welcome Section ──────────────────
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: sp(22),
                            backgroundImage: const AssetImage(
                              AppImages.profile,
                            ),
                          ),
                          SizedBox(width: w(12)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  AppStrings.welcome,
                                  style: AppTextStyle.subtitleText(context),
                                ),
                                SizedBox(height: h(4)),
                                Text(
                                  AppStrings.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.titleText(context),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: w(8)),
                          Container(
                            padding: EdgeInsets.all(sp(10)),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            child: Image.asset(
                              AppImages.bell,
                              width: sp(20),
                              height: sp(20),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: h(24)),

                      // ── Search Section ────────────────────
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: sp(14)),
                        height: h(48),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(sp(12)),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              AppImages.search,
                              width: sp(20),
                              height: sp(20),
                              fit: BoxFit.contain,
                            ),
                            SizedBox(width: w(8)),
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: AppStrings.search,
                                  hintStyle: AppTextStyle.subtitleText(context),
                                  border: InputBorder.none,
                                  isCollapsed: true,
                                ),
                              ),
                            ),
                            SizedBox(width: w(8)),
                            Image.asset(
                              AppImages.filter,
                              width: sp(20),
                              height: sp(20),
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: h(24)),

                      // ── Special Offers ────────────────────
                      Text(
                        AppStrings.special,
                        style: AppTextStyle.titleText(context),
                      ),
                      SizedBox(height: h(16)),

                      SizedBox(
                        height: isTablet ? h(160) : h(137),

                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          clipBehavior: Clip.none,
                          itemCount: specialOffers.length,
                          itemBuilder: (context, index) =>
                              specialCard(context, specialOffers[index]),
                        ),
                      ),

                      SizedBox(height: h(8)),
                      Center(
                        child: Image.asset(
                          'assets/images/Group 52.png',
                          width: sp(22),
                          fit: BoxFit.contain,
                        ),
                      ),

                      SizedBox(height: h(24)),

                      // ── Category Chips ────────────────────
                      SizedBox(
                        height: h(44),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: categoryChipList.length,
                          itemBuilder: (context, index) => categoryChips(
                            context,
                            category: categoryChipList[index],
                            isSelected: _selectedCategoryIndex == index,
                            onTap: () {
                              setState(() => _selectedCategoryIndex = index);
                            },
                          ),
                        ),
                      ),

                      SizedBox(height: h(24)),

                      // ── Most Interested ───────────────────
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppStrings.interested,
                            style: AppTextStyle.titleText(context),
                          ),
                          Text(
                            AppStrings.view,
                            style: AppTextStyle.viewAll(context),
                          ),
                        ],
                      ),
                      SizedBox(height: h(16)),

                      SizedBox(
                        height: isTablet ? h(270) : h(246),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: interestedList.length,
                          itemBuilder: (context, index) {
                            final item = interestedList[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => DetailScreen(
                                      image: item['image']!,
                                      name: item['name']!,
                                      price: item['price']!,
                                    ),
                                  ),
                                );
                              },
                              child: interestedCard(
                                context,
                                image: item['image']!,
                                name: item['name']!,
                                seller: item['seller']!,
                                price: item['price']!,
                              ),
                            );
                          },
                        ),
                      ),

                      SizedBox(height: h(24)),

                      // ── Popular ───────────────────────────
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Popular",
                            style: AppTextStyle.titleText(context),
                          ),
                          Text(
                            "View All",
                            style: AppTextStyle.viewAll(context),
                          ),
                        ],
                      ),
                      SizedBox(height: h(16)),

                      SizedBox(
                        height: isTablet ? h(150) : h(110),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: popularList.length,
                          itemBuilder: (context, index) {
                            final item = popularList[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => DetailScreen(
                                      image: item['image']!,
                                      name: item['title']!,
                                      price: item['price']!,
                                    ),
                                  ),
                                );
                              },
                              child: popularCard(
                                context,
                                image: item['image']!,
                                title: item['title']!,
                                subtitle: item['subtitle']!,
                                price: item['price']!,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── specialCard ──────────────────────────────────
  Widget specialCard(BuildContext context, Map<String, String> offer) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    bool isTablet = ResponsiveHelpers.isTablet(context);

    return Container(
      width: isTablet ? w(265) : w(260),
      margin: EdgeInsets.only(right: w(12)),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(w(12)),
            child: Image.asset(
              offer['imagePath']!,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(w(12)),
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Colors.black.withOpacity(0.5), Colors.transparent],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(w(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(offer['title']!, style: AppTextStyle.titleMedium(context)),
                SizedBox(height: h(4)),
                Text(
                  offer['subtitle']!,
                  style: AppTextStyle.titleSmall(context),
                ),
               Spacer(),
                SizedBox(
                  height: h(34),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(w(50)),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: w(16)),
                      elevation: 0,
                    ),
                    onPressed: () {},
                    child: Text(
                      AppStrings.specialButton,
                      style: AppTextStyle.titleSmall(context),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── categoryChips ─────────────────────────────────
  Widget categoryChips(
    BuildContext context, {
    required Map<String, dynamic> category,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    double sp(double px) => ResponsiveHelpers.sp(context, px);

    final backgroundColor = isSelected ? AppColors.primary : Colors.white;
    final contentColor = isSelected ? Colors.white : Colors.grey;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        margin: EdgeInsets.only(right: w(12)),
        padding: EdgeInsets.symmetric(vertical: h(8), horizontal: w(16)),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(w(16)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              category['icon'] as IconData,
              color: contentColor,
              size: sp(20),
            ),
            SizedBox(width: w(6)),
            Text(
              category['categoryName'] as String,
              style: AppTextStyle.titleSmall(context).copyWith(
                color: contentColor,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── _buildNavItem ─────────────────────────────────
  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    double h(double px) => ResponsiveHelpers.h(context, px);
    double sp(double px) => ResponsiveHelpers.sp(context, px);
    final color = isSelected ? AppColors.primary : Colors.grey;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: sp(20)),
          SizedBox(height: h(4)),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: sp(11),
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  //  Outside the class — at the bottom of the file

  Widget interestedCard(
    BuildContext context, {
    required String image,
    required String name,
    required String seller,
    required String price,
  }) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    double sp(double px) => ResponsiveHelpers.sp(context, px);
    bool isTablet = ResponsiveHelpers.isTablet(context);

    return Card(
      margin: EdgeInsets.only(right: w(16), bottom: h(8)),

      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(w(16))),
      child: Container(
        margin: EdgeInsets.only(right: w(12)),
        width: isTablet ? w(200) : w(200),
        padding: EdgeInsets.all(w(14)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: .min,
          children: [
            //  Fixed image height so text always has room
            Center(
              child: Image.asset(
                image,
                height: isTablet ? h(110) : h(130),
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),

            Spacer(),
            //  Row with Expanded so long names don't push icon out
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.titleText(context),
                      ),
                      SizedBox(height: isTablet ? h(2) : h(2)),
                      Text(
                        seller,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.subtitleText(context),
                      ),
                    ],
                  ),
                ),

                //  Fixed icon button size
                Container(
                  width: w(25),
                  height: w(30),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle, //  cleaner than borderRadius: 50
                    color: AppColors.primary,
                  ),
                  child: Icon(
                    Icons.shopping_bag,
                    color: Colors.white,
                    size: sp(18), //  was sp(14), more visible
                  ),
                ),
              ],
            ),

            Spacer(),

            Text(price, style: AppTextStyle.highlightedPrice(context)),
          ],
        ),
      ),
    );
  }

  Widget popularCard(
    BuildContext context, {
    required String image,
    required String title,
    required String subtitle,
    required String price,
  }) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    bool isTablet = ResponsiveHelpers.isTablet(context);

    return Card(
      margin: EdgeInsets.only(right: w(16), bottom: h(8)),
      elevation: 1,

      child: Container(
        padding: EdgeInsets.all(w(12)),
        width: isTablet ? w(220) : w(260),
        child: Row(
          children: [
            Container(
              width: w(70),
              height: w(70),
              padding: EdgeInsets.all(w(10)),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(w(10)),
                color: Colors.grey.shade200,
              ),
              child: Image.asset(image, fit: BoxFit.contain),
            ),
            SizedBox(width: w(12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.titleText(context),
                  ),
                  SizedBox(height: h(4)),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.subtitleText(context),
                  ),
                  SizedBox(height: h(8)),
                  Text(price, style: AppTextStyle.highlightedPrice(context)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    double sp(double px) => ResponsiveHelpers.sp(context, px);

    final navItems = [
      {'icon': Icons.home, 'label': AppStrings.home},
      {'icon': Icons.favorite_border, 'label': AppStrings.favourite},
      {'icon': Icons.shopping_cart_outlined, 'label': AppStrings.shopping},
      {'icon': Icons.person_outline, 'label': AppStrings.profile},
    ];

    return Drawer(
      width: w(260), //  controlled drawer width
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  Drawer header — profile section
            Padding(
              padding: EdgeInsets.all(w(20)),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: sp(28),
                    backgroundImage: const AssetImage(AppImages.profile),
                  ),
                  SizedBox(width: w(12)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.name,
                        style: AppTextStyle.titleText(context),
                      ),
                      Text(
                        AppStrings.welcome,
                        style: AppTextStyle.subtitleText(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Divider(color: Colors.grey.shade200),

            SizedBox(height: h(8)),

            //  Nav items
            ...List.generate(navItems.length, (index) {
              final item = navItems[index];
              final isSelected = _selectedNavIndex == index;
              final color = isSelected ? AppColors.primary : Colors.grey;

              return GestureDetector(
                onTap: () {
                  setState(() => _selectedNavIndex = index);
                  Navigator.of(context).pop(); //  close drawer on tap
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: EdgeInsets.symmetric(
                    horizontal: w(12),
                    vertical: h(4),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: w(16),
                    vertical: h(12),
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary.withOpacity(0.1) //  soft highlight
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(w(12)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        item['icon'] as IconData,
                        color: color,
                        size: sp(22),
                      ),
                      SizedBox(width: w(16)),
                      Text(
                        item['label'] as String,
                        style: TextStyle(
                          color: color,
                          fontSize: sp(15),
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),

                      //  Active indicator bar on right
                      if (isSelected) ...[
                        const Spacer(),
                        Container(
                          width: w(4),
                          height: h(24),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(w(2)),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),

            const Spacer(),

            //  AR button at bottom of drawer
            Padding(
              padding: EdgeInsets.all(w(20)),
              child: SizedBox(
                width: double.infinity,
                height: h(48),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(w(12)),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {},
                  icon: Icon(
                    Icons.remove_red_eye_outlined,
                    color: Colors.white,
                    size: sp(20),
                  ),
                  label: Text(
                    'AR View',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: sp(14),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: h(16)),
          ],
        ),
      ),
    );
  }
}
