import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../widgets/responsive_page.dart';

const _pageBackground = Color(0xFFF5F5F5);
const _accentOrange = Color(0xFFFF7F41);
const _mutedGrey = Color(0xFF8A8A8A);
const _textDark = Color(0xFF111111);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const _phoneLength = 10;

  final _phoneController = TextEditingController();

  bool get _isPhoneValid => _phoneController.text.length == _phoneLength;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _onGetOtp() {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    if (!_isPhoneValid) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Enter a valid 10-digit phone number.')),
      );
      return;
    }

    Navigator.of(context).pushNamed('/otp', arguments: _phoneController.text);
  }

  @override
  Widget build(BuildContext context) {
    final sz = AppSizes.of(context);
    final windowWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: _pageBackground,
      body: SafeArea(
        child: ResponsivePage(
          builder: (context, available) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: available.height * 0.4,
                width: double.infinity,
                child: Image.asset(
                  'assets/images/login_illustration.png',
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: sz.gap),
              Text(
                'Log in to manage your bills',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: sz.heading,
                  fontWeight: FontWeight.w800,
                  color: _textDark,
                ),
              ),
              SizedBox(height: sz.gap / 2),
              Text(
                'Access your billing dashboard to generate invoices, '
                'track payments, and manage expenses with ease.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: sz.body,
                  height: 1.4,
                  color: _textDark,
                ),
              ),
              SizedBox(height: sz.gap * 1.5),
              Text(
                'Phone Number*',
                style: TextStyle(
                  fontSize: sz.body,
                  fontWeight: FontWeight.w600,
                  color: _accentOrange,
                ),
              ),
              SizedBox(height: sz.gap / 2),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                maxLength: _phoneLength,
                onChanged: (_) => setState(() {}),
                style: TextStyle(fontSize: sz.body),
                decoration: InputDecoration(
                  counterText: '',
                  hintText: 'Enter phone number',
                  hintStyle: TextStyle(color: _mutedGrey),
                  prefixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(width: 14),
                      Icon(
                        Icons.phone,
                        color: _accentOrange,
                        size: sz.body * 1.3,
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 1,
                        height: sz.body * 1.6,
                        color: _mutedGrey,
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                  suffixIcon: _isPhoneValid
                      ? Padding(
                          padding: const EdgeInsets.only(right: 14),
                          child: Icon(
                            Icons.check_circle,
                            color: _accentOrange,
                            size: sz.body * 1.5,
                          ),
                        )
                      : null,
                  contentPadding: EdgeInsets.symmetric(vertical: sz.gap),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFBDBDBD)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFBDBDBD)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: _accentOrange,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              SizedBox(height: sz.gap * 1.5),
              SizedBox(
                width: AppSizes.buttonWidth(windowWidth),
                height: sz.buttonHeight,
                child: ElevatedButton(
                  onPressed: _onGetOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _accentOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'GET OTP',
                    style: TextStyle(
                      fontSize: sz.body * 1.1,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
