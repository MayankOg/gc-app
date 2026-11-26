import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/seed_data.dart';
import '../services/local_storage_service.dart';
import '../theme/app_colors.dart';
import '../widgets/curved_header.dart';
import '../widgets/placeholder_sheet.dart';
import 'main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.storage,
    this.canGoBack = true,
  });

  final LocalStorageService storage;
  final bool canGoBack;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _identifierController = TextEditingController(
    text: SeedData.defaultProfile.mobile,
  );
  final TextEditingController _pinController = TextEditingController();

  bool _useAadhaarMode = false;
  bool _showPinStep = false;
  bool _obscurePin = true;
  String? _errorText;

  @override
  void dispose() {
    _identifierController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  void _toggleAuthMode() {
    setState(() {
      _useAadhaarMode = !_useAadhaarMode;
      _showPinStep = false;
      _errorText = null;
      _identifierController.text =
          _useAadhaarMode ? '8421 0012 4590' : widget.storage.profile.mobile;
    });
  }

  void _onContinueFromIdentifier() {
    final val = _identifierController.text.replaceAll(' ', '').trim();
    if (_useAadhaarMode) {
      if (val.length < 12) {
        setState(() => _errorText = 'Enter a 12-digit Aadhaar or 16-digit VID');
        return;
      }
    } else {
      if (val.length < 10) {
        setState(() => _errorText = 'Enter a valid 10-digit mobile number');
        return;
      }
    }
    setState(() {
      _errorText = null;
      _showPinStep = true;
      _pinController.clear();
    });
  }

  Future<void> _onVerifyPin() async {
    final pin = _pinController.text.trim();
    final ok = await widget.storage.completeLogin(
      identifier: _identifierController.text.trim(),
      pin: pin,
      viaAadhaar: _useAadhaarMode,
    );
    if (!mounted) return;
    if (!ok) {
      setState(() {
        _errorText =
            'Incorrect PIN. Use offline placeholder PIN ${SeedData.hardcodedPin}.';
      });
      return;
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => MainShell(storage: widget.storage),
      ),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            _buildTopHeader(context),
            Expanded(
              child: SafeArea(
                top: false,
                child: LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(22, 24, 22, 16),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 40,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (!_showPinStep)
                              ..._buildIdentifierBody()
                            else
                              ..._buildPinBody(),
                            const Spacer(),
                            const SizedBox(height: 16),
                            Center(
                              child: GestureDetector(
                                onTap: () => showFillerReplicaPlaceholder(
                                  context,
                                  title: 'Need Help?',
                                  subtitle:
                                      'Offline Demo Auth: Enter any 10-digit mobile or 12-digit Aadhaar/VID and use Security PIN ${SeedData.hardcodedPin}.',
                                ),
                                child: RichText(
                                  text: const TextSpan(
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      color: AppColors.textSecondary,
                                    ),
                                    children: [
                                      TextSpan(text: 'Facing Trouble - '),
                                      TextSpan(
                                        text: 'Need Help?',
                                        style: TextStyle(
                                          color: AppColors.primaryPurple,
                                          fontWeight: FontWeight.w600,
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
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopHeader(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;
    return Container(
      width: double.infinity,
      height: 220 + topPad,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginHeaderTop, AppColors.splashMid],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: LoginHeaderDoodlesPainter()),
          ),
          if (widget.canGoBack || _showPinStep)
            Positioned(
              top: topPad + 10,
              left: 10,
              child: IconButton(
                onPressed: () {
                  if (_showPinStep) {
                    setState(() {
                      _showPinStep = false;
                      _errorText = null;
                    });
                  } else if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.white,
                  size: 26,
                ),
              ),
            ),
          Center(
            child: Padding(
              padding: EdgeInsets.only(top: topPad + 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/logos/digilocker_logo_white.png',
                    height: 50,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'DigiLocker',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          height: 1.05,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        width: 185,
                        height: 1,
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                      const Text(
                        'Document Wallet to Empower Citizens',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildIdentifierBody() {
    return [
      Text(
        _useAadhaarMode ? 'Aadhaar / VID Login' : 'Login or Create Account',
        style: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
      const SizedBox(height: 12),
      Text(
        _useAadhaarMode
            ? 'Enter your Aadhaar or VID number to proceed'
            : 'Enter your mobile number to proceed',
        style: const TextStyle(
          fontSize: 14,
          color: AppColors.textSecondary,
        ),
      ),
      const SizedBox(height: 16),
      Container(
        height: 54,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD5D5DD)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            if (!_useAadhaarMode) ...[
              const Text(
                '+91',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: TextField(
                controller: _identifierController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
                ],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: _useAadhaarMode ? 'XXXX XXXX XXXX' : 'Mobile number',
                  hintStyle: const TextStyle(color: AppColors.textMuted),
                ),
              ),
            ),
          ],
        ),
      ),
      if (_errorText != null) ...[
        const SizedBox(height: 8),
        Text(
          _errorText!,
          style: const TextStyle(color: AppColors.logoutRed, fontSize: 12.5),
        ),
      ],
      const SizedBox(height: 20),
      SizedBox(
        width: double.infinity,
        height: 52,
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primaryPurple,
            shape: const StadiumBorder(),
          ),
          onPressed: _onContinueFromIdentifier,
          child: const Text(
            'Continue',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
      const SizedBox(height: 18),
      Center(
        child: RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            children: [
              TextSpan(text: 'By continuing, I agree to  '),
              TextSpan(
                text: 'Terms of Service',
                style: TextStyle(
                  color: AppColors.primaryPurple,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 22),
      const Row(
        children: [
          Expanded(child: Divider(color: AppColors.divider, thickness: 1.2)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              'or',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          ),
          Expanded(child: Divider(color: AppColors.divider, thickness: 1.2)),
        ],
      ),
      const SizedBox(height: 22),
      Center(
        child: GestureDetector(
          onTap: _toggleAuthMode,
          child: Text(
            _useAadhaarMode
                ? 'Try using Mobile Number'
                : 'Try using Aadhaar or VID Number',
            style: const TextStyle(
              color: AppColors.primaryPurple,
              fontSize: 14.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    ];
  }

  List<Widget> _buildPinBody() {
    return [
      const Text(
        'Enter 6-Digit Security PIN',
        style: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
      const SizedBox(height: 10),
      Text(
        'Placeholder offline auth for ${widget.storage.profile.name} (${_identifierController.text.trim()})',
        style: const TextStyle(fontSize: 13.5, color: AppColors.textSecondary),
      ),
      const SizedBox(height: 18),
      Container(
        height: 54,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD5D5DD)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _pinController,
                keyboardType: TextInputType.number,
                obscureText: _obscurePin,
                maxLength: 6,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                style: const TextStyle(
                  fontSize: 18,
                  letterSpacing: 6,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                decoration: const InputDecoration(
                  counterText: '',
                  border: InputBorder.none,
                  hintText: '• • • • • •',
                  hintStyle: TextStyle(
                    letterSpacing: 4,
                    color: AppColors.textMuted,
                  ),
                ),
                onSubmitted: (_) => _onVerifyPin(),
              ),
            ),
            IconButton(
              onPressed: () => setState(() => _obscurePin = !_obscurePin),
              icon: Icon(
                _obscurePin
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.textSecondary,
                size: 20,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      Row(
        children: [
          const Expanded(
            child: Text(
              'Demo PIN: ${SeedData.hardcodedPin}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.primaryPurple,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              _pinController.text = SeedData.hardcodedPin;
            },
            child: const Text(
              'Auto-fill ${SeedData.hardcodedPin}',
              style: TextStyle(
                fontSize: 12.5,
                color: AppColors.primaryPurple,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      if (_errorText != null) ...[
        const SizedBox(height: 4),
        Text(
          _errorText!,
          style: const TextStyle(color: AppColors.logoutRed, fontSize: 12.5),
        ),
      ],
      const SizedBox(height: 16),
      SizedBox(
        width: double.infinity,
        height: 52,
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primaryPurple,
            shape: const StadiumBorder(),
          ),
          onPressed: _onVerifyPin,
          child: const Text(
            'Sign In',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    ];
  }
}
