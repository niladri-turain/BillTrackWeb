import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';

const _pageBackground = Color(0xFFF5F5F5);
const _accentOrange = Color(0xFFFF7F41);
const _mutedGrey = Color(0xFF8A8A8A);
const _textDark = Color(0xFF111111);

class _OnboardingPage {
  const _OnboardingPage({
    required this.image,
    required this.title,
    this.description,
    this.bullets,
  });

  final String image;
  final String title;
  final String? description;
  final List<String>? bullets;
}

const _pages = [
  _OnboardingPage(
    image: 'assets/images/onboarding_1.png',
    title: 'Welcome To BillTrack',
    description:
        'Simplify your billing and payments. Track expenses, automate '
        'payments, and stay on top of your finances.',
  ),
  _OnboardingPage(
    image: 'assets/images/onboarding_2.png',
    title: 'Smart Billing Tools',
    bullets: [
      'Generate GST-compliant invoices.',
      'Track invoices with real-time updates.',
      'Use powerful analytics to grow your business.',
      'Access your data from multiple devices anytime, anywhere.',
    ],
  ),
  _OnboardingPage(
    image: 'assets/images/onboarding_3.png',
    title: 'Optimize Your Workflow',
    bullets: [
      'Automate recurring invoices and reminders.',
      'Save time with ready-made templates.',
      'Use expense tracking and budgeting tools for better financial insights.',
    ],
  ),
];

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _pages.length - 1;

  String get _buttonLabel {
    if (_isLast) return 'GET STARTED';
    if (_index == 0) return 'NEXT';
    return 'CONTINUE';
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToLogin() {
    Navigator.of(context).pushReplacementNamed('/login');
  }

  void _onButtonPressed() {
    if (_isLast) {
      _goToLogin();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final sz = AppSizes.of(context);
    final windowWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: _pageBackground,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) => _OnboardingView(page: _pages[i]),
              ),
            ),
            SizedBox(height: sz.gap),
            _PageDots(count: _pages.length, index: _index),
            SizedBox(height: sz.gap),
            SizedBox(
              width: AppSizes.buttonWidth(windowWidth),
              height: sz.buttonHeight,
              child: ElevatedButton(
                onPressed: _onButtonPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _accentOrange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _buttonLabel,
                    style: TextStyle(
                      fontSize: sz.body,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            TextButton(
              onPressed: _goToLogin,
              child: Text(
                'SKIP',
                style: TextStyle(
                  fontSize: sz.body,
                  fontWeight: FontWeight.w700,
                  color: _mutedGrey,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            SizedBox(height: sz.gap),
          ],
        ),
      ),
    );
  }
}

class _OnboardingView extends StatelessWidget {
  const _OnboardingView({required this.page});

  final _OnboardingPage page;

  @override
  Widget build(BuildContext context) {
    final sz = AppSizes.of(context);
    final windowWidth = MediaQuery.sizeOf(context).width;
    final sidePadding = AppSizes.horizontalPadding(windowWidth);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Image takes a share of the page height; the rest is text.
        final imageHeight = constraints.maxHeight * 0.45;

        // FittedBox scales the whole page down if it still does not fit,
        // so nothing overflows on a small window.
        return Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              width: constraints.maxWidth - sidePadding * 2,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: imageHeight,
                    width: double.infinity,
                    child: Image.asset(page.image, fit: BoxFit.contain),
                  ),
                  SizedBox(height: sz.gap),
                  Text(
                    page.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: sz.heading,
                      fontWeight: FontWeight.w800,
                      color: _textDark,
                    ),
                  ),
                  SizedBox(height: sz.gap),
                  if (page.description != null)
                    Text(
                      page.description!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: sz.body,
                        height: 1.4,
                        color: _textDark,
                      ),
                    )
                  else
                    // Bullet block sits in the center; text inside is left-aligned.
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (final bullet in page.bullets!)
                            Padding(
                              padding: EdgeInsets.only(bottom: sz.gap / 2),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.arrow_circle_right_outlined,
                                    color: _accentOrange,
                                    size: sz.body * 1.4,
                                  ),
                                  SizedBox(width: sz.gap / 2),
                                  Flexible(
                                    child: Text(
                                      bullet,
                                      style: TextStyle(
                                        fontSize: sz.body,
                                        height: 1.4,
                                        color: _mutedGrey,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: i == index ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == index ? _accentOrange : _mutedGrey,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
      ],
    );
  }
}
