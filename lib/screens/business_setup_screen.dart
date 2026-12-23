import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../widgets/responsive_page.dart';

const _pageBackground = Color(0xFFF5F5F5);
const _accentOrange = Color(0xFFFF7F41);
const _softOrange = Color(0xFFFBE3D6);
const _successGreen = Color(0xFF2DBE60);
const _mutedGrey = Color(0xFF8A8A8A);
const _borderGrey = Color(0xFFBDBDBD);
const _textDark = Color(0xFF111111);

const _businessTypes = [
  'Imitation Jewellery Shop',
  'Retail Shop',
  'Restaurant',
  'Wholesale',
  'Service Business',
  'Other',
];

const _states = [
  'Andhra Pradesh',
  'Arunachal Pradesh',
  'Assam',
  'Bihar',
  'Chhattisgarh',
  'Goa',
  'Gujarat',
  'Haryana',
  'Himachal Pradesh',
  'Jharkhand',
  'Karnataka',
  'Kerala',
  'Madhya Pradesh',
  'Maharashtra',
  'Manipur',
  'Meghalaya',
  'Mizoram',
  'Nagaland',
  'Odisha',
  'Punjab',
  'Rajasthan',
  'Sikkim',
  'Tamil Nadu',
  'Telangana',
  'Tripura',
  'Uttar Pradesh',
  'Uttarakhand',
  'West Bengal',
  'Andaman and Nicobar Islands',
  'Chandigarh',
  'Dadra and Nagar Haveli and Daman and Diu',
  'Delhi',
  'Jammu and Kashmir',
  'Ladakh',
  'Lakshadweep',
  'Puducherry',
];

class BusinessSetupScreen extends StatefulWidget {
  const BusinessSetupScreen({super.key});

  @override
  State<BusinessSetupScreen> createState() => _BusinessSetupScreenState();
}

class _BusinessSetupScreenState extends State<BusinessSetupScreen> {
  final _pageController = PageController();
  int _index = 0;

  // Step 1
  final _nameController = TextEditingController();
  final _gstController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  String? _businessType;

  // Step 2
  final _streetController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _cityController = TextEditingController();
  String? _state;

  @override
  void dispose() {
    _pageController.dispose();
    for (final c in [
      _nameController,
      _gstController,
      _emailController,
      _phoneController,
      _streetController,
      _pincodeController,
      _cityController,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _showMessage(String text) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(text)));
  }

  void _onButtonPressed() {
    if (_index == 0) {
      if (_nameController.text.trim().isEmpty) {
        _showMessage('Enter your business name.');
        return;
      }
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Saving the business is not connected yet.
      _showMessage('Business setup is not connected yet.');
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
              child: PageView(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _index = i),
                children: [
                  _stepOne(sz, windowWidth),
                  _stepTwo(sz, windowWidth),
                ],
              ),
            ),
            SizedBox(height: sz.gap),
            _dots(),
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
                child: Text(
                  _index == 0 ? 'CONTINUE' : 'PROCEED',
                  style: TextStyle(
                    fontSize: sz.body * 1.1,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
            SizedBox(height: sz.gap),
          ],
        ),
      ),
    );
  }

  Widget _stepOne(AppSizes sz, double windowWidth) {
    return _page(
      sz: sz,
      windowWidth: windowWidth,
      children: [
        _field(
          sz: sz,
          controller: _nameController,
          hint: 'Business name',
          showCheck: true,
        ),
        SizedBox(height: sz.gap),
        _field(
          sz: sz,
          controller: _gstController,
          hint: 'GST Number (Optional)',
        ),
        SizedBox(height: sz.gap),
        _dropdown(
          sz: sz,
          hint: 'Select business type',
          value: _businessType,
          items: _businessTypes,
          onChanged: (v) => setState(() => _businessType = v),
        ),
        SizedBox(height: sz.gap),
        _field(
          sz: sz,
          controller: _emailController,
          hint: 'Email',
          keyboard: TextInputType.emailAddress,
          showCheck: true,
        ),
        SizedBox(height: sz.gap),
        _field(
          sz: sz,
          controller: _phoneController,
          hint: 'Phone number',
          keyboard: TextInputType.phone,
          showCheck: true,
        ),
      ],
    );
  }

  Widget _stepTwo(AppSizes sz, double windowWidth) {
    return _page(
      sz: sz,
      windowWidth: windowWidth,
      children: [
        Container(
          width: sz.logo * 0.45,
          height: sz.logo * 0.45,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: _accentOrange, width: 2),
          ),
          child: Icon(
            Icons.storefront_outlined,
            color: _mutedGrey,
            size: sz.logo * 0.2,
          ),
        ),
        SizedBox(height: sz.gap),
        TextButton.icon(
          onPressed: () => _showMessage('Logo upload is not connected yet.'),
          style: TextButton.styleFrom(
            backgroundColor: _softOrange,
            foregroundColor: _accentOrange,
            padding: EdgeInsets.symmetric(
              horizontal: sz.gap * 1.5,
              vertical: sz.gap,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          icon: const Icon(Icons.file_upload_outlined),
          label: Text(
            'Upload Logo',
            style: TextStyle(
              fontSize: sz.body * 1.1,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: sz.gap),
        _field(sz: sz, controller: _streetController, hint: 'Street'),
        SizedBox(height: sz.gap),
        _field(
          sz: sz,
          controller: _pincodeController,
          hint: 'Pincode',
          keyboard: TextInputType.number,
        ),
        SizedBox(height: sz.gap),
        _field(sz: sz, controller: _cityController, hint: 'City'),
        SizedBox(height: sz.gap),
        _dropdown(
          sz: sz,
          hint: 'Select state',
          value: _state,
          items: _states,
          onChanged: (v) => setState(() => _state = v),
        ),
      ],
    );
  }

  /// Shared page: illustration, heading, then the step's fields.
  Widget _page({
    required AppSizes sz,
    required double windowWidth,
    required List<Widget> children,
  }) {
    return ResponsivePage(
      builder: (context, available) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: available.height * 0.25,
            width: double.infinity,
            child: Image.asset(
              'assets/images/business_illustration.png',
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: sz.gap),
          Text(
            'Set Up Your Business',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: sz.heading,
              fontWeight: FontWeight.w800,
              color: _textDark,
            ),
          ),
          SizedBox(height: sz.gap),
          ...children,
        ],
      ),
    );
  }

  InputDecoration _decoration(
    AppSizes sz, {
    required String hint,
    Widget? suffix,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: _borderGrey),
    );

    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: _mutedGrey, fontSize: sz.body),
      suffixIcon: suffix,
      counterText: '',
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(
        horizontal: sz.gap * 1.2,
        vertical: sz.gap,
      ),
      border: border,
      enabledBorder: border,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _accentOrange, width: 1.5),
      ),
    );
  }

  Widget _field({
    required AppSizes sz,
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboard,
    bool showCheck = false,
  }) {
    final filled = controller.text.trim().isNotEmpty;

    return TextField(
      controller: controller,
      keyboardType: keyboard,
      style: TextStyle(fontSize: sz.body, color: _textDark),
      onChanged: (_) => setState(() {}),
      decoration: _decoration(
        sz,
        hint: hint,
        suffix: showCheck && filled
            ? Icon(
                Icons.check_circle,
                color: _successGreen,
                size: sz.body * 1.5,
              )
            : null,
      ),
    );
  }

  Widget _dropdown({
    required AppSizes sz,
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      icon: Icon(
        Icons.arrow_drop_down,
        color: _accentOrange,
        size: sz.body * 2,
      ),
      style: TextStyle(fontSize: sz.body, color: _textDark),
      decoration: _decoration(sz, hint: hint),
      items: [
        for (final item in items)
          DropdownMenuItem(value: item, child: Text(item)),
      ],
      onChanged: onChanged,
    );
  }

  Widget _dots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < 2; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: i == _index ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == _index ? _accentOrange : _borderGrey,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
      ],
    );
  }
}
