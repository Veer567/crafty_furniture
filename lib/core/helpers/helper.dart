import 'package:flutter/material.dart';

class ResponsiveHelpers {
  ResponsiveHelpers._();

  // Current screen size
  static Size mediaQuery(BuildContext context) =>
      MediaQuery.of(context).size;



  // Is this a tablet (shortestSide >= 600 — rotation safe)
  static bool isTablet(BuildContext context) =>
      mediaQuery(context).shortestSide >= 600;

  // Is device in landscape mode
  static bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  // Is phone (not tablet)
  static bool isPhone(BuildContext context) =>
      !isTablet(context);

  // Tablet + landscape
  static bool isTabletLandscape(BuildContext context) =>
      isTablet(context) && isLandscape(context);

  // Tablet + portrait
  static bool isTabletPortrait(BuildContext context) =>
      isTablet(context) && !isLandscape(context);

  //  Phone + landscape
  static bool isPhoneLandscape(BuildContext context) =>
      isPhone(context) && isLandscape(context);

  //  Phone + portrait
  static bool isPhonePortrait(BuildContext context) =>
      isPhone(context) && !isLandscape(context);

  // Width scaling
  static double w(BuildContext context, double px) {
    const baseWidth = 375.0;

    final side = isTablet(context)
        ? mediaQuery(context).shortestSide  // tablet — rotation safe
        : isPhoneLandscape(context)
        ? mediaQuery(context).height    //  phone landscape — height becomes the narrow side
        : mediaQuery(context).width;

    return px * (side / baseWidth);
  }

  // Height scaling

  /*Example:  button 100px wide on a 375px screen.
   On a 750px screen it becomes 100 × (750/375) = 200px.
   It scales up proportionally!
   */
  static double h(BuildContext context, double px) {
    const baseHeight = 812.0;

    final referenceHeight = isTabletLandscape(context)
        ? mediaQuery(context).longestSide   // tablet landscape — use longest side
        : isPhoneLandscape(context)
        ? mediaQuery(context).longestSide //  phone landscape — width becomes the long side
        : mediaQuery(context).height;     // phone portrait — normal height

    return px * (referenceHeight / baseHeight);
  }

  // Font / Icon scaling
  static double sp(BuildContext context, double px) {
    const baseWidth = 375.0;

    final side = isTablet(context)
        ? mediaQuery(context).shortestSide  // tablet — stable across rotations
        : isPhoneLandscape(context)
        ? mediaQuery(context).height    //  phone landscape — use shorter dimension
        : mediaQuery(context).width;    // phone portrait — normal

    final scale = side / baseWidth;
    final cappedScale = isTablet(context) ? scale.clamp(0.0, 1.3) : scale;
    return px * cappedScale;
  }

  // Screen padding
/*  static EdgeInsets screenPadding(BuildContext context) {
    if (isTabletLandscape(context)) {
      // Wide tablet — more horizontal breathing room
      return EdgeInsets.symmetric(
        horizontal: mediaQuery(context).width * 0.10,
        vertical: mediaQuery(context).height * 0.03,
      );
    } else if (isTabletPortrait(context)) {
      return EdgeInsets.symmetric(
        horizontal: mediaQuery(context).width * 0.15,
        vertical: mediaQuery(context).height * 0.02,
      );
    } else if (isPhoneLandscape(context)) {
      //  Phone landscape — less vertical padding (height is limited)
      return EdgeInsets.symmetric(
        horizontal: w(context, 24),
        vertical: h(context, 10), //  reduced — screen is short in landscape
      );
    } else {
      // Phone portrait — normal
      return EdgeInsets.symmetric(
        horizontal: w(context, 24),
        vertical: h(context, 20),
      );
    }
  }

  static EdgeInsets silverPadding(BuildContext context){
    if (isTabletLandscape(context)){
    return EdgeInsets.fromLTRB(w(context,100), h(context,0), w(context,100), h(context,0));
    }else if (isTabletPortrait(context)) {
      return EdgeInsets.fromLTRB(w(context,50), h(context,0), w(context,50), h(context,10));
    }
    else{
      return EdgeInsets.fromLTRB(w(context,24), h(context,0), w(context,24), h(context,10));
    }
  }*/

  static double horizontalPadding(BuildContext context) {
    if (isTabletLandscape(context)) return w(context, 100);
    if (isTabletPortrait(context)) return w(context, 50);
    return w(context, 24); // phone (portrait + landscape)
  }

  // ── Screen Padding ─────────────────────────────────────────────────────────
  // Full padding used on regular screens (has vertical padding too).

  static EdgeInsets screenPadding(BuildContext context) {
    final horizontal = horizontalPadding(context); // ← same as silverPadding

    if (isTabletLandscape(context)) {
      return EdgeInsets.symmetric(
        horizontal: horizontal,
        vertical: mediaQuery(context).height * 0.03,
      );
    } else if (isTabletPortrait(context)) {
      return EdgeInsets.symmetric(
        horizontal: horizontal,
        vertical: mediaQuery(context).height * 0.02,
      );
    } else if (isPhoneLandscape(context)) {
      return EdgeInsets.symmetric(
        horizontal: horizontal,
        vertical: h(context, 10),
      );
    } else {
      // Phone portrait
      return EdgeInsets.symmetric(
        horizontal: horizontal,
        vertical: h(context, 20),
      );
    }
  }

  // ── Sliver Padding ─────────────────────────────────────────────────────────
  // Used inside the SliverAppBar / SliverPersistentHeader.
  // Same horizontal as screenPadding — no top padding, small bottom padding.

  static EdgeInsets silverPadding(BuildContext context) {
    final horizontal = horizontalPadding(context); // ← same as screenPadding

    return EdgeInsets.fromLTRB(
      horizontal,
      0,
      horizontal,
      isTablet(context) ? h(context, 10) : 0,
    );
  }
}

