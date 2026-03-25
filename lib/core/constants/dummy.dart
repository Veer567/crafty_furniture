/* App bar fixed with search bar (Text is not disappearing)
         SliverAppBar(
            surfaceTintColor: AppColors.backgroundWhite,
            backgroundColor: AppColors.backgroundWhite,
            elevation: 0,
            pinned: true,
            floating: true,
            snap: true,
            toolbarHeight: 0,                    // ✅ no default toolbar space
            automaticallyImplyLeading: false,    // ✅ no default back button
            title: const SizedBox.shrink(),      // ✅ empty title — takes no space

            // ── Everything pinned — welcome + search bar ──
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(h(142)), // ✅ tall enough for both
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w(24),   // ✅ horizontal only — no vertical gap
                  vertical: h(8),      // ✅ small vertical — just breathing room
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // ── Welcome Row ───────────────────────
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        // ✅ Hamburger icon — tablet only
                        if (isTablet)
                          IconButton(
                            onPressed: () =>
                                _scaffoldKey.currentState?.openDrawer(),
                            icon: Icon(Icons.menu, size: sp(24)),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                          ),
                        if (isTablet) SizedBox(width: w(8)),

                        // Profile avatar
                        CircleAvatar(
                          radius: sp(22),
                          backgroundImage: const AssetImage(AppImages.profile),
                        ),
                        SizedBox(width: w(12)),

                        // Welcome + Name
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

                        // Bell icon
                        Container(
                          padding: EdgeInsets.all(sp(10)),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.white,
                          ),
                          child: Image.asset(
                            AppImages.bell,
                            width: sp(20),
                            height: sp(20),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: h(12)),     // ✅ gap between welcome and search

                    // ── Search Bar ────────────────────────
                    _buildSearchBar(context, w, h, sp),

                  ],
                ),
              ),
            ),
          ),*/

//Text is disappearing
/*SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.backgroundWhite,
            surfaceTintColor: AppColors.backgroundWhite,
            elevation: 0,
            expandedHeight: isTablet ? 230 : 170,
            collapsedHeight:  138,
            automaticallyImplyLeading: false,

            flexibleSpace: LayoutBuilder(
              builder: (context, constraints) {
                final top = MediaQuery.of(context).padding.top;

                const double searchAreaHeight = 72.0;
                const double maxHeaderHeight = 120.0;
                const double minHeaderHeight = 70.0;

                final maxHeight = top + maxHeaderHeight + searchAreaHeight;
                final minHeight = top + minHeaderHeight + searchAreaHeight;

                double t =
                    (constraints.maxHeight - minHeight) /
                    (maxHeight - minHeight);
                t = t.clamp(0.0, 1.0);

                // Header row height animates between 70 and 120
                final double headerHeight =
                    minHeaderHeight + t * (maxHeaderHeight - minHeaderHeight);

                return Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    // Status bar spacer
                    SizedBox(height: top),

                    // ── Animated Header Row ──────────────────────────────
                    SizedBox(
                      height: headerHeight,
                      child: Padding(
                        padding: ResponsiveHelpers.silverPadding(context),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            //  Profile — always visible
                            if (isTablet)
                              IconButton(
                                onPressed: () =>
                                    _scaffoldKey.currentState?.openDrawer(),
                                icon: Icon(Icons.menu, size: sp(24)),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              ),
                            if (isTablet) const SizedBox(width: 8),

                            CircleAvatar(
                              radius: sp(22),
                              backgroundImage: AssetImage(AppImages.profile),
                            ),

                            const SizedBox(width: 12),

                            //  Welcome text — fades out on scroll
                            Expanded(
                              child: Opacity(
                                opacity: t,
                                child: Transform.translate(
                                  offset: Offset(0, (1 - t) * 10),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        AppStrings.welcome,
                                        style: AppTextStyle.subtitleText(
                                          context,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        AppStrings.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyle.titleText(context),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            //  Bell — always visible
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                              child: Image.asset(
                                AppImages.bell,
                                width: 20,
                                height: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ── Fixed Search Bar ─────────────────────────────────
                    // Always visible, never scrolls away
                    SizedBox(
                      height: 60,
                      child: Padding(
                        padding: ResponsiveHelpers.silverPadding(context),
                        child: _buildSearchBar(context, w, h, sp),
                      ),
                    ),
                    SizedBox(height: 8)
                  ],

                );
              },
            ),
          )*/

/* only search bar is stuck
         SliverAppBar(
            surfaceTintColor: AppColors.backgroundWhite,
            backgroundColor: AppColors.backgroundWhite,
            elevation: 0,
            pinned: true,
            floating: true,
            snap: true,
            expandedHeight: isTablet ? 220 : 180,
            collapsedHeight:h(10), // enough for search bar + safe padding
            toolbarHeight: 0,    // hide default toolbar
            title: const SizedBox.shrink(),
            leading: IconButton(
              icon: Icon(Icons.menu, size: sp(24)),
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            ),
          flexibleSpace: FlexibleSpaceBar(
            collapseMode: CollapseMode.pin,
            background: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w(16),
                  vertical: h(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        // ✅ Hamburger icon ONLY on tablet — sits beside welcome
                        if (isTablet)
                          IconButton(
                            onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                            icon: Icon(Icons.menu, size: sp(24)),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(), // removes extra padding
                          ),

                        if (isTablet) SizedBox(width: w(8)),

                        // Profile avatar
                        CircleAvatar(
                          radius: sp(22),
                          backgroundImage: const AssetImage(AppImages.profile),
                        ),
                        SizedBox(width: w(12)),

                        // Welcome text
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(AppStrings.welcome,
                                  style: AppTextStyle.subtitleText(context)),
                              SizedBox(height: h(4)),
                              Text(AppStrings.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.titleText(context)),
                            ],
                          ),
                        ),

                        SizedBox(width: w(8)),

                        // Bell icon
                        Container(
                          padding: EdgeInsets.all(sp(10)),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.white,
                          ),
                          child: Image.asset(AppImages.bell,
                              width: sp(20), height: sp(20)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

            // Only this part stays visible when collapsed
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(h(80)),
              child: Padding(
                padding: EdgeInsets.fromLTRB(w(16), h(8), w(16), h(30)),
                child: _buildSearchBar(context, w, h, sp),
              ),
            ),
          ),*/