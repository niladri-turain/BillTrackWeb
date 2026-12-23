import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';

/// Shared page layout for all screens.
///
/// - Content is capped at [maxContentWidth], so on a wide window the fields
///   do not stretch across the whole screen. It stays centered.
/// - Everything is scaled down (FittedBox) to fit the window, so the whole
///   form stays on one screen with no scrolling.
///
/// [builder] receives the size of the content area, so you can give an
/// illustration a height as a share of the page, e.g. `available.height * 0.3`.
class ResponsivePage extends StatelessWidget {
  const ResponsivePage({
    super.key,
    required this.builder,
    this.maxContentWidth = 420,
  });

  final Widget Function(BuildContext context, Size available) builder;
  final double maxContentWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final sidePadding = AppSizes.horizontalPadding(constraints.maxWidth);
        final contentWidth = math.min(
          constraints.maxWidth - sidePadding * 2,
          maxContentWidth,
        );

        return Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              width: contentWidth,
              child: builder(
                context,
                Size(contentWidth, constraints.maxHeight),
              ),
            ),
          ),
        );
      },
    );
  }
}
