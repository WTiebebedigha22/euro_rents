import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_components.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});
  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _email = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;
  @override
  void dispose() { _email.dispose(); super.dispose(); }

  Future<void> _sendReset() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: _email.text.trim());
      if (mounted) {
        showAuthMessage(context, 'If an account exists for this email, a reset link has been sent.');
        Navigator.pop(context);
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) showAuthMessage(context, e.message ?? 'Could not send reset email.');
    } catch (_) {
      if (mounted) showAuthMessage(context, 'Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => AuthPageFrame(
    title: 'Reset password', subtitle: 'Enter the email address linked to your account. We will send you a secure reset link.',
    children: [
      Form(key: _formKey, child: Column(children: [
        AuthField(label: 'Email address', hint: 'you@example.com', controller: _email, keyboardType: TextInputType.emailAddress,
          validator: (v) => v == null || !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim()) ? 'Enter a valid email address' : null),
        const SizedBox(height: 10),
        AuthPrimaryButton(label: 'Send reset link', loading: _loading, onPressed: _sendReset),
      ])),
    ],
  );
}
