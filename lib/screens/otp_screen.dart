import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_sizes.dart';
import '../widgets/responsive_page.dart';

const _pageBackground = Color(0xFFF5F5F5);
const _accentOrange = Color(0xFFFF7F41);
const _mutedGrey = Color(0xFF8A8A8A);
const _textDark = Color(0xFF111111);

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _otpLength = 4;
  static const _resendSeconds = 90;

  final _controllers = List.generate(
    _otpLength,
    (_) => TextEditingController(),
  );
  final _focusNodes = List.generate(_otpLength, (_) => FocusNode());

  Timer? _timer;
  int _secondsLeft = _resendSeconds;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  /// Starts the resend countdown. Does not call setState by itself.
  void _startTimer() {
    _timer?.cancel();
    _secondsLeft = _resendSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  String get _otp => _controllers.map((c) => c.text).join();

  String get _formattedTime {
    final m = _secondsLeft ~/ 60;
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _onDigitChanged(int index, String value) {
    setState(() {});

    if (value.isNotEmpty) {
      if (index < _otpLength - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
        if (_otp.length == _otpLength) _onVerify();
      }
    } else if (index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  void _showMessage(String text) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(text)));
  }

  void _onVerify() {
    // OTP is not checked against a server yet; go on to business setup.
    Navigator.of(context).pushReplacementNamed('/business');
  }

  void _onResend() {
    setState(() => _startTimer());
    _showMessage('OTP resent.');
  }

  @override
  Widget build(BuildContext context) {
    final sz = AppSizes.of(context);

    // Phone number is passed from the login screen as a route argument.
    final phone = ModalRoute.of(context)?.settings.arguments as String? ?? '';
    final boxSize = sz.buttonHeight * 1.3;

    return Scaffold(
      backgroundColor: _pageBackground,
      body: SafeArea(
        child: ResponsivePage(
          builder: (context, available) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: available.height * 0.42,
                width: double.infinity,
                child: Image.asset(
                  'assets/images/otp_illustration.png',
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: sz.gap),
              Text(
                'Verify Your Mobile Number',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: sz.heading,
                  fontWeight: FontWeight.w800,
                  color: _textDark,
                ),
              ),
              SizedBox(height: sz.gap / 2),
              Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontSize: sz.body,
                    height: 1.4,
                    color: _textDark,
                  ),
                  children: [
                    const TextSpan(text: 'Enter the OTP sent to '),
                    TextSpan(
                      text: phone.isEmpty ? 'your number' : '+91 $phone',
                      style: const TextStyle(
                        color: _accentOrange,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const TextSpan(
                      text: ' to verify and access your account securely.',
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: sz.gap * 1.5),
              Text(
                'Enter Your OTP',
                style: TextStyle(
                  fontSize: sz.body,
                  fontWeight: FontWeight.w600,
                  color: _accentOrange,
                ),
              ),
              SizedBox(height: sz.gap),
              // FittedBox keeps the 4 boxes in one row on narrow windows.
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < _otpLength; i++)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: sz.gap / 2),
                        child: SizedBox(
                          width: boxSize,
                          child: TextField(
                            controller: _controllers[i],
                            focusNode: _focusNodes[i],
                            textAlign: TextAlign.center,
                            textAlignVertical: TextAlignVertical.center,
                            maxLength: 1,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            onChanged: (v) => _onDigitChanged(i, v),
                            style: TextStyle(
                              fontSize: sz.heading,
                              fontWeight: FontWeight.w700,
                              color: _textDark,
                            ),
                            decoration: InputDecoration(
                              counterText: '',
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: boxSize * 0.3,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: _accentOrange,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: _accentOrange,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: sz.gap * 1.5),
              if (_secondsLeft > 0)
                Column(
                  children: [
                    Text(
                      "Didn't receive the OTP?",
                      style: TextStyle(fontSize: sz.body, color: _mutedGrey),
                    ),
                    SizedBox(height: sz.gap / 4),
                    Text.rich(
                      TextSpan(
                        style: TextStyle(fontSize: sz.body, color: _mutedGrey),
                        children: [
                          const TextSpan(text: 'Resend in '),
                          TextSpan(
                            text: _formattedTime,
                            style: const TextStyle(
                              color: _accentOrange,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              else
                TextButton(
                  onPressed: _onResend,
                  child: Text(
                    'Resend OTP',
                    style: TextStyle(
                      fontSize: sz.body,
                      fontWeight: FontWeight.w700,
                      color: _accentOrange,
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
