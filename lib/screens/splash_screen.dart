import 'dart:async';

import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const _splashDuration = Duration(seconds: 2);

  @override
  void initState() {
    super.initState();
    // Timer(_splashDuration, () {
    //   if (mounted) {
    //     Navigator.of(context).pushReplacementNamed('/login');
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Everything scales with the window's shorter side, so the
            // layout shrinks instead of overflowing when the window is small.
            final shortestSide = constraints.biggest.shortestSide;
            final logoSize = (shortestSide * 0.45).clamp(60.0, 360.0);
            final poweredSize = (shortestSide * 0.04).clamp(4.0, 18.0);
            final brandSize = (shortestSide * 0.06).clamp(6.0, 26.0);
            final bottomPadding = (shortestSide * 0.04).clamp(8.0, 32.0);

            return Column(
              children: [
                Expanded(
                  child: Center(
                    child: Image.asset(
                      'assets/images/logo.png',
                      width: logoSize,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: bottomPadding),
                  // FittedBox shrinks the text block if the window is tiny.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Powered By',
                          style: TextStyle(
                            fontSize: poweredSize,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        SizedBox(height: brandSize * 0.2),
                        Text(
                          'BillTrack',
                          style: TextStyle(
                            fontSize: brandSize,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF333333),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
