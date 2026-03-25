import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:crafty/core/constants/app_images.dart';
import 'package:crafty/core/constants/app_strings.dart';
import 'package:crafty/screens/DetailScreen.dart';
import 'package:crafty/theme/app_colors.dart';
import 'package:crafty/theme/app_text_style.dart';
import 'package:crafty/core/constants/app_data.dart';
import 'package:crafty/core/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _selectedCategoryIndex = 0;
  int _selectedNavIndex = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  /* In flutter widgets don't know about each other.
    * GlobalKey solves this — it's like giving the Scaffold a name tag
    * so any widget anywhere in the tree can find it and control it
    */
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _onNavTap(int index) {
    setState(() => _selectedNavIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    double sp(double px) => ResponsiveHelpers.sp(context, px);
    bool isTablet = ResponsiveHelpers.isTablet(context);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.backgroundWhite,

      drawer: _buildDrawer(context),

      bottomNavigationBar: AnimatedBottomNavigationBar.builder(
        itemCount: 4,
        activeIndex: _selectedNavIndex,
        gapLocation: GapLocation.center,
        notchSmoothness: .smoothEdge,
        backgroundColor: Colors.white,
        splashColor: Colors.transparent,
        splashSpeedInMilliseconds: 1,
        elevation: 8,
        leftCornerRadius: 0,
        rightCornerRadius: 0,
        onTap: (index) => _onNavTap(index),
        tabBuilder: (int index, bool isActive) {
          // define icons and labels
          final icons = [
            Icons.home,
            Icons.favorite_border,
            Icons.shopping_cart_outlined,
            Icons.person_outline,
          ];
          final labels = [
            AppStrings.home,
            AppStrings.favourite,
            AppStrings.shopping,
            AppStrings.profile,
          ];

          return Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icons[index],
                size: sp(22),
                color: isActive ? AppColors.primary : Colors.grey,
              ),
              SizedBox(height: h(4)),
              Text(
                labels[index],
                style: TextStyle(
                  fontSize: sp(11),
                  color: isActive ? AppColors.primary : Colors.grey,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(sp(30)),
        ),
        elevation: 8,
        backgroundColor: AppColors.primary,
        onPressed: () {},
        child: const Icon(
          Icons.remove_red_eye_outlined,
          color: AppColors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      body: CustomScrollView(
        slivers: [
          // Header: search stays pinned, welcome text collapses away.
          SliverPersistentHeader(
            pinned: true,
            delegate: HomeHeaderDelegate(
              topPadding: MediaQuery.of(context).padding.top,
              isTablet: isTablet,
              scaffoldKey: _scaffoldKey,
              buildSearchBar: (ctx) => _buildSearchBar(ctx, w, h, sp),
            ),
          ),

          // ── Content below the pinned search bar ───────────────────────────
          SliverPadding(
            padding: ResponsiveHelpers.silverPadding(context),
            sliver:  SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Special Offers
                  Text(
                    AppStrings.special,
                    style: AppTextStyle.titleText(context),
                  ),
                  SizedBox(height: h(16)),

                  _isLoading
                      ? _shimmerSpecialOffers(context)
                      : SizedBox(
                          height: isTablet ? h(160) : h(137),
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: specialOffers.length,
                            itemBuilder: (context, index) =>
                                specialCard(context, specialOffers[index]),
                          ),
                        ),

                  SizedBox(height: h(8)),
                  Center(
                    child: Image.asset(
                      AppImages.dots,
                      width: sp(22),
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: h(24)),

                  // Category Chips
                  _isLoading
                      ? _shimmerChips(context)
                      : SizedBox(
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

                  // Most Interested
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
                  _isLoading
                      ? _shimmerInterestedCards(context)
                      : SizedBox(
                          height: isTablet ? h(270) : h(246),
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: interestedList.length,
                            itemBuilder: (context, index) {
                              final item = interestedList[index];
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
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

                  // Popular
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.popular,
                        style: AppTextStyle.titleText(context),
                      ),
                      Text(
                        AppStrings.view,
                        style: AppTextStyle.viewAll(context),
                      ),
                    ],
                  ),
                  SizedBox(height: h(16)),

                  _isLoading
                      ? _shimmerPopularCards(context)
                      : SizedBox(
                          height: isTablet ? h(150) : h(110),
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: popularList.length,
                            itemBuilder: (context, index) {
                              final item = popularList[index];
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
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

                  SizedBox(height: h(32)), // bottom spacing
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── specialCard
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

    final backgroundColor = isSelected ? AppColors.primary : AppColors.white;
    final contentColor = isSelected ? AppColors.white : AppColors.subText;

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
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6),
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

  // ── InterestedCard ─────────────────────────────────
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
      color: AppColors.white,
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
              child: Hero(
                tag: image,
                child: Image.asset(
                  image,
                  height: isTablet ? h(110) : h(130),
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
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
                    color: AppColors.white,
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

  // ── PopularCard ─────────────────────────────────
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
      color: AppColors.white,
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
              child: Hero(
                tag: image,
                child: Image.asset(image, fit: BoxFit.contain),
              ),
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

  // ── _buildDrawer ─────────────────────────────────
  Widget _buildDrawer(BuildContext context) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    double sp(double px) => ResponsiveHelpers.sp(context, px);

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
              final color = isSelected ? AppColors.primary : AppColors.subText;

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
                    color: AppColors.white,
                    size: sp(20),
                  ),
                  label: Text(
                    'AR View',
                    style: TextStyle(
                      color: AppColors.white,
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

  Widget _buildSearchBar(
    BuildContext context,
    double Function(double) w,
    double Function(double) h,
    double Function(double) sp,
  ) {
    return Container(
      height: h(48),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(sp(12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: sp(20)),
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
    );
  }

  // ── Shimmer for Special Offers ──────────────────
  Widget _shimmerSpecialOffers(BuildContext context) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: SizedBox(
        height: h(137),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 3,
          itemBuilder: (_, __) => Container(
            width: w(260),
            margin: EdgeInsets.only(right: w(12)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(w(12)),
            ),
          ),
        ),
      ),
    );
  }

  // ── Shimmer for Category Chips ──────────────────
  Widget _shimmerChips(BuildContext context) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: SizedBox(
        height: h(44),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 4,
          itemBuilder: (_, __) => Container(
            width: w(90),
            margin: EdgeInsets.only(right: w(12)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(w(16)),
            ),
          ),
        ),
      ),
    );
  }

  // ── Shimmer for Interested Cards ─────────────────
  Widget _shimmerInterestedCards(BuildContext context) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: SizedBox(
        height: h(246),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 3,
          itemBuilder: (_, __) => Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              width: w(200),
              margin: EdgeInsets.only(right: w(16)),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(w(16)),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Shimmer for Popular Cards ─────────────────
  Widget _shimmerPopularCards(BuildContext context) {
    double w(double px) => ResponsiveHelpers.w(context, px);
    double h(double px) => ResponsiveHelpers.h(context, px);
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: SizedBox(
        height: h(110),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 3,
          itemBuilder: (_, __) => Container(
            width: w(260),
            margin: EdgeInsets.only(right: w(16)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(w(12)),
            ),
          ),
        ),
      ),
    );
  }
}


class HomeHeaderDelegate extends SliverPersistentHeaderDelegate {

  // ── Passed-in data ─────────────────────────────────────────────────────────
  // These come from the screen via the constructor.
  // The delegate is a separate class with no direct access to the screen's
  // context or state, so everything it needs must be passed in explicitly.

  /// Height of the OS status bar (camera notch area).
  /// Passed in via MediaQuery.of(context).padding.top from the screen.
  /// Cannot be read here directly since context is only available in build().
  final double topPadding;

  /// Whether the device is a tablet.
  /// Used to show/hide the drawer menu icon in the header row.
  final bool isTablet;

  final GlobalKey<ScaffoldState> scaffoldKey;

  /// The search bar widget, passed as a function so the delegate
  /// can call it with the correct BuildContext at build time.
  /// Type: Widget Function(BuildContext) — a function that takes
  /// a context and returns a widget.
  final Widget Function(BuildContext) buildSearchBar;

  const HomeHeaderDelegate({
    required this.topPadding,
    required this.isTablet,
    required this.scaffoldKey,
    required this.buildSearchBar,
  });


  /// Height of the search bar zone. Never animates — always stays the same.
  static const double _searchAreaHeight = 68.0;

  /// Profile row height when the header is fully expanded (user at top of page).
  static const double _maxHeaderHeight = 120.0;

  /// Profile row height when the header is fully collapsed (user scrolled up).
  static const double _minHeaderHeight = 70.0;



  /// Total height when fully expanded.
  /// Flutter uses this to know how far the header can grow.
  @override
  double get maxExtent => topPadding + _maxHeaderHeight + _searchAreaHeight;

  /// Total height when fully collapsed.
  /// Flutter uses this to know the minimum the header can shrink to.
  @override
  double get minExtent => topPadding + _minHeaderHeight + _searchAreaHeight;

  /// Tells Flutter whether to rebuild the header when a new delegate is provided.
  /// We only rebuild when topPadding or isTablet changes
  /// Normal scrolling does NOT trigger this — it only triggers build().
  @override
  bool shouldRebuild(HomeHeaderDelegate oldDelegate) =>
      oldDelegate.topPadding != topPadding ||
          oldDelegate.isTablet != isTablet;

  @override
  Widget build(
      BuildContext context,
      double shrinkOffset,
      bool overlapsContent,
      ) {

    // t is the single number that drives ALL animations in this header.
    // t = 1.0 → header is fully expanded  (user at top of page)
    // t = 0.0 → header is fully collapsed (user scrolled all the way up)
    // t = 0.5 → halfway between the two

    final double t = (1 - shrinkOffset / (maxExtent - minExtent)).clamp(
      0.0,
      1.0,
    );

    // ── Animated header row height ────────────────────────────────────────────
    // t=1.0 → 120px (tall, expanded)
    // t=0.0 → 70px  (short, collapsed)
    // t=0.5 → 95px  (halfway)
    final double headerHeight =
        _minHeaderHeight + t * (_maxHeaderHeight - _minHeaderHeight);


    double sp(double px) => ResponsiveHelpers.sp(context, px);

    // ── UI ────────────────────────────────────────────────────────────────────
    return Container(
      color: AppColors.backgroundWhite,
      child: Column(

        // MainAxisSize.min — Column takes only as much height as its children need.
        mainAxisSize: MainAxisSize.min,
        children: [

          //Status bar spacer
          // Pushes all content below the OS status bar (clock, battery, notch).
          SizedBox(height: topPadding),

          //Animated profile row
          // Height animates between 70px and 120px as the user scrolls.
          SizedBox(
            height: headerHeight, // this is what animates
            child: Padding(
              padding: ResponsiveHelpers.silverPadding(context),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  // Tablet only — hamburger menu to open the Scaffold drawer.
                  if (isTablet) ...[
                    IconButton(
                      onPressed: () => scaffoldKey.currentState?.openDrawer(),
                      icon: Icon(Icons.menu, size: sp(24)),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 8),
                  ],

                  // Profile avatar — always fully visible, never animated.
                  CircleAvatar(
                    radius: sp(22),
                    backgroundImage: AssetImage(AppImages.profile),
                  ),
                  const SizedBox(width: 12),

                  Expanded(
                    child: Opacity(
                      opacity: t, // 1.0 = fully visible, 0.0 = invisible
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.welcome,
                            style: AppTextStyle.subtitleText(context),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            AppStrings.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis, // prevents text overflow on small screens
                            style: AppTextStyle.titleText(context),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Image.asset(AppImages.bell, width: 20, height: 20),
                  ),
                ],
              ),
            ),
          ),

          //Search bar (pinned, never animates)
          SizedBox(
            height: 60,
            child: Padding(
              padding: ResponsiveHelpers.silverPadding(context),

              child: buildSearchBar(context),
            ),
          ),

          const SizedBox(height: 8),
        ],
      ),
    );
  }
}