import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/route_arguments.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/services/authservice.dart';

class PhonePage extends StatefulWidget {
  const PhonePage({super.key});

  @override
  State<PhonePage> createState() => _PhonePageState();
}

class _PhonePageState extends State<PhonePage> {
  final _phone = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    // 0300... ya 300... dono chalen: sirf number bacha lo
    var digits = _phone.text.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('0')) digits = digits.substring(1);

    if (digits.length != 10) {
      _show('Number Must be 11 Digits Long');
      return;
    }
    final fullNumber = '+92$digits';

    setState(() => _loading = true);

    await AuthService.instance.sendOtp(
      phoneNumber: fullNumber,
      onCodeSent: (verificationId, resendToken) {
        if (!mounted) return;
        setState(() => _loading = false);
        Navigator.pushNamed(
          context,
          AppRoutes.otp,
          arguments: OtpRouteArgument(
            verificationId: verificationId,
            phoneNumber: fullNumber,
            resendToken: resendToken,
          ),
        );
      },
      onError: (message) {
        if (!mounted) return;
        setState(() => _loading = false);
        _show(message);
      },
      onAutoVerified: () {
        if (!mounted) return;
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.home,
          (r) => false,
        );
      },
    );
  }

  void _show(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF2457C5);
    const textColor = Color(0xFF202939);
    const hintColor = Color(0xFF7B8494);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header :
                  const Icon(
                    Icons.phone_android_outlined,
                    size: 42,
                    color: primaryColor,
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Phone Verification',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 29,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                      letterSpacing: -0.6,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Enter your phone number to receive a verification code.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: hintColor),
                  ),

                  const SizedBox(height: 38),

                  // Phone Number Label :
                  const Text(
                    'Phone Number',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),

                  const SizedBox(height: 9),

                  // Phone Number Field :
                  TextField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: '3001234567',
                      prefixIcon: const Icon(
                        Icons.phone_outlined,
                        color: hintColor,
                        size: 21,
                      ),
                      prefixText: '+92 ',
                      prefixStyle: const TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 17,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFE1E5EB)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFE1E5EB)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(
                          color: primaryColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Enter your 10-digit mobile number without the country code.',
                    style: TextStyle(fontSize: 12, color: hintColor),
                  ),

                  const SizedBox(height: 26),

                  // Send OTP Button :
                  SizedBox(
                    height: 52,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _loading ? null : _sendOtp,
                      child: _loading
                          ? const SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              'Send OTP',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Back Navigation :
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Back to Login',
                      style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
