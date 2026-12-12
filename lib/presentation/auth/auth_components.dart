import 'package:flutter/material.dart';

const Color euroInk = Color(0xFF17191D);
const Color euroMuted = Color(0xFF858B96);
const Color euroCanvas = Color(0xFFF6F7F9);
const Color euroLine = Color(0xFFE9EBEF);

class AuthPageFrame extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Widget> children;
  final bool showBack;
  const AuthPageFrame({super.key, required this.title, required this.subtitle, required this.children, this.showBack = true});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (showBack) IconButton(onPressed: () => Navigator.maybePop(context), icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 19), padding: EdgeInsets.zero, alignment: Alignment.centerLeft),
        const SizedBox(height: 28),
        Center(child: Column(children: [
          Container(width: 68, height: 68, decoration: BoxDecoration(color: euroInk, borderRadius: BorderRadius.circular(22)), child: const Icon(Icons.directions_car_filled_rounded, color: Colors.white, size: 34)),
          const SizedBox(height: 12),
          const Text('EURO RENS', style: TextStyle(fontSize: 13, letterSpacing: 3.2, fontWeight: FontWeight.w800, color: euroInk)),
        ])),
        const SizedBox(height: 38),
        Text(title, style: const TextStyle(fontSize: 29, height: 1.15, fontWeight: FontWeight.w800, color: euroInk, letterSpacing: -0.8)),
        const SizedBox(height: 9),
        Text(subtitle, style: const TextStyle(fontSize: 14, height: 1.55, color: euroMuted)),
        const SizedBox(height: 28),
        ...children,
      ]),
    )),
  );
}

class AuthField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscure;
  final Widget? suffix;
  final String? Function(String?)? validator;
  const AuthField({super.key, required this.label, required this.hint, required this.controller, this.keyboardType = TextInputType.text, this.obscure = false, this.suffix, this.validator});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 17),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: euroInk)),
      const SizedBox(height: 8),
      TextFormField(
        controller: controller, keyboardType: keyboardType, obscureText: obscure, validator: validator,
        style: const TextStyle(fontSize: 15, color: euroInk),
        decoration: InputDecoration(
          hintText: hint, hintStyle: const TextStyle(color: Color(0xFFADB2BB), fontSize: 14),
          filled: true, fillColor: euroCanvas, contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
          suffixIcon: suffix,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: euroLine)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: euroInk, width: 1.3)),
          errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFFD94B55))),
        ),
      ),
    ]),
  );
}

class AuthPrimaryButton extends StatelessWidget {
  final String label;
  final bool loading;
  final VoidCallback? onPressed;
  const AuthPrimaryButton({super.key, required this.label, required this.onPressed, this.loading = false});
  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity, height: 54, child: ElevatedButton(
    onPressed: loading ? null : onPressed,
    style: ElevatedButton.styleFrom(backgroundColor: euroInk, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
    child: loading ? const SizedBox(width: 21, height: 21, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
  ));
}

void showAuthMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
}
