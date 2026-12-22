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
    return Scaffold(
      appBar: AppBar(title: const Text('Phone Login')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListView(
            padding: const EdgeInsets.all(24),
            shrinkWrap: true,
            children: [
              const Text(
                'Enter Phone Number For An Otp',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  prefixText: '+92 ',
                  hintText: '3001234567',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 50,
                child: FilledButton(
                  onPressed: _loading ? null : _sendOtp,
                  child: _loading
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Send OTP'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
