import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_components.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  bool _obscure = true;

  @override
  void dispose() { _email.dispose(); _password.dispose(); super.dispose(); }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _email.text.trim(), password: _password.text,
      );
      // MyApp listens to authStateChanges and routes the signed-in user.
    } on FirebaseAuthException catch (e) {
      if (mounted) showAuthMessage(context, e.message ?? 'Unable to sign in. Please try again.');
    } catch (_) {
      if (mounted) showAuthMessage(context, 'Something went wrong. Please try again.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => AuthPageFrame(
    title: 'Welcome back', subtitle: 'Sign in to continue to your next drive.',
    showBack: false,
    children: [
      Form(key: _formKey, child: Column(children: [
        AuthField(label: 'Email address', hint: 'you@example.com', controller: _email, keyboardType: TextInputType.emailAddress,
          validator: (v) => v == null || !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim()) ? 'Enter a valid email address' : null),
        AuthField(label: 'Password', hint: 'Enter your password', controller: _password, obscure: _obscure,
          suffix: IconButton(onPressed: () => setState(() => _obscure = !_obscure), icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: euroMuted)),
          validator: (v) => v == null || v.isEmpty ? 'Enter your password' : null),
        Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () => Navigator.pushNamed(context, '/forgot-password'), child: const Text('Forgot password?', style: TextStyle(color: euroInk, fontWeight: FontWeight.w700)))),
        const SizedBox(height: 12),
        AuthPrimaryButton(label: 'Sign in', loading: _loading, onPressed: _login),
      ])),
      const SizedBox(height: 26),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text("Don't have an account? ", style: TextStyle(color: euroMuted)),
        GestureDetector(onTap: () => Navigator.pushNamed(context, '/register'), child: const Text('Create account', style: TextStyle(color: euroInk, fontWeight: FontWeight.w800))),
      ]),
    ],
  );
}
