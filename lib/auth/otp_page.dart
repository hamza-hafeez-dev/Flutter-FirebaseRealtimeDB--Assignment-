import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/route_arguments.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/services/authservice.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key, required this.args});
  final OtpRouteArgument args;

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final _code = TextEditingController();
  late String _verificationId;
  int? _resendToken;
  bool _loading = false;
  int _seconds = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _verificationId = widget.args.verificationId;
    _resendToken = widget.args.resendToken;
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    super.dispose();
  }

  // Dobara bhejne ka 60 second ka countdown
  void _startTimer() {
    _timer?.cancel();
    _seconds = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_seconds == 0) {
        t.cancel();
      } else {
        setState(() => _seconds--);
      }
    });
  }

  Future<void> _verify() async {
    final code = _code.text.trim();
    if (code.length != 6) {
      _show('6 digit ka code likho');
      return;
    }

    setState(() => _loading = true);
    try {
      await AuthService.instance.verifyOtp(_verificationId, code);
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (r) => false);
    } on FirebaseAuthException catch (e) {
      _show(AuthService.instance.phoneErrorMessage(e.code));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _resend() async {
    setState(() => _loading = true);
    await AuthService.instance.sendOtp(
      phoneNumber: widget.args.phoneNumber,
      resendToken: _resendToken,
      onCodeSent: (verificationId, resendToken) {
        if (!mounted) return;
        setState(() {
          _verificationId = verificationId;
          _resendToken = resendToken;
          _loading = false;
        });
        _startTimer();
        _show('Naya code bhej diya');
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
                    Icons.mark_email_read_outlined,
                    size: 42,
                    color: primaryColor,
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Verify Your Number',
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
                    'Enter the verification code sent to your phone.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: hintColor),
                  ),

                  const SizedBox(height: 32),

                  // Phone Number Information :
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE1E5EB)),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.phone_android_outlined,
                          color: primaryColor,
                          size: 22,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Verification Code Sent To',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: hintColor,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.args.phoneNumber,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // OTP Label :
                  const Text(
                    'Enter 6-Digit Code',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // OTP Input Field :
                  TextField(
                    controller: _code,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 8,
                      color: textColor,
                    ),
                    decoration: InputDecoration(
                      hintText: '------',
                      hintStyle: const TextStyle(
                        color: Color(0xFFB8BFCA),
                        letterSpacing: 8,
                      ),
                      counterText: '',
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 18,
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

                  const SizedBox(height: 26),

                  // Verify Button :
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
                      onPressed: _loading ? null : _verify,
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
                              'Verify OTP',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Resend OTP :
                  const Text(
                    "Didn't receive the code?",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: hintColor),
                  ),

                  const SizedBox(height: 4),

                  TextButton(
                    onPressed: (_seconds == 0 && !_loading) ? _resend : null,
                    child: Text(
                      _seconds == 0
                          ? 'Resend Code'
                          : 'Resend After ($_seconds s)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _seconds == 0 ? primaryColor : hintColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Back Navigation :
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Change Phone Number',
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
