import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'auth_components.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _loading = false;
  bool _showPassword = false;
  bool _showConfirm = false;

  @override
  void dispose() {
    _first.dispose(); _last.dispose(); _username.dispose(); _email.dispose(); _password.dispose(); _confirm.dispose(); super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final email = _email.text.trim();
      final first = _first.text.trim();
      final last = _last.text.trim();
      final username = _username.text.trim();
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: _password.text);
      final user = credential.user;
      if (user != null) {
        await user.updateDisplayName('$first $last'.trim());
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'firstName': first, 'lastName': last, 'name': '$first $last'.trim(),
          'username': username, 'email': email, 'role': 'user',
          'createdAt': FieldValue.serverTimestamp(),
        });
        // The root auth listener opens the marketplace after account creation.
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) showAuthMessage(context, e.message ?? 'Account creation failed.');
    } catch (_) {
      if (mounted) showAuthMessage(context, 'Unable to create your account. Please try again.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => AuthPageFrame(
    title: 'Create your account', subtitle: 'A few details and you are ready to find your next ride.',
    children: [
      Form(key: _formKey, child: Column(children: [
        AuthField(label: 'First name', hint: 'First name', controller: _first, validator: (v) => v == null || v.trim().isEmpty ? 'Enter your first name' : null),
        AuthField(label: 'Last name', hint: 'Last name', controller: _last, validator: (v) => v == null || v.trim().isEmpty ? 'Enter your last name' : null),
        AuthField(label: 'Username', hint: 'Choose a username', controller: _username, validator: (v) => v == null || v.trim().length < 3 ? 'Use at least 3 characters' : null),
        AuthField(label: 'Email address', hint: 'you@example.com', controller: _email, keyboardType: TextInputType.emailAddress, validator: (v) => v == null || !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim()) ? 'Enter a valid email address' : null),
        AuthField(label: 'Password', hint: 'At least 6 characters', controller: _password, obscure: !_showPassword,
          suffix: IconButton(onPressed: () => setState(() => _showPassword = !_showPassword), icon: Icon(_showPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined)),
          validator: (v) => v == null || v.length < 6 ? 'Password must be at least 6 characters' : null),
        AuthField(label: 'Confirm password', hint: 'Re-enter your password', controller: _confirm, obscure: !_showConfirm,
          suffix: IconButton(onPressed: () => setState(() => _showConfirm = !_showConfirm), icon: Icon(_showConfirm ? Icons.visibility_outlined : Icons.visibility_off_outlined)),
          validator: (v) => v != _password.text ? 'Passwords do not match' : null),
        const SizedBox(height: 8),
        AuthPrimaryButton(label: 'Create account', loading: _loading, onPressed: _register),
      ])),
      const SizedBox(height: 24),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text('Already have an account? ', style: TextStyle(color: euroMuted)),
        GestureDetector(onTap: () => Navigator.pop(context), child: const Text('Sign in', style: TextStyle(color: euroInk, fontWeight: FontWeight.w800))),
      ]),
    ],
  );
}
