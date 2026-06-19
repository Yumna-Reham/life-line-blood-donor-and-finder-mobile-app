import 'package:flutter/material.dart';

import '../../models/donor_model.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final bloodController = TextEditingController();
  final cityController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();
  bool _isLoading = false;

  Future<void> _handleSignup() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final bloodGroup = bloodController.text.trim();
    final city = cityController.text.trim();
    final phone = phoneController.text.trim();
    final password = passwordController.text.trim();

    if (name.isEmpty ||
        email.isEmpty ||
        bloodGroup.isEmpty ||
        city.isEmpty ||
        phone.isEmpty ||
        password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete all fields.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final credential = await _authService.signUp(email, password);
      final user = credential.user;
      if (user == null) {
        throw Exception('Unable to create user account.');
      }

      final donor = DonorModel(
        uid: user.uid,
        name: name,
        email: email,
        bloodGroup: bloodGroup,
        city: city,
        phone: phone,
      );

      await Future.wait([
        _firestoreService.addDonor(donor),
        _firestoreService.addUser(donor),
      ]);

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/home');
    } catch (error) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Signup failed: $error')));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Create Account',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Register as a blood donor and let the community find you in an emergency.',
                  style: TextStyle(color: Colors.black54, height: 1.4),
                ),
                const SizedBox(height: 28),
                CustomTextField(
                  controller: nameController,
                  hintText: 'Full Name',
                ),
                const SizedBox(height: 16),
                CustomTextField(controller: emailController, hintText: 'Email'),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: bloodController,
                  hintText: 'Blood Group',
                ),
                const SizedBox(height: 16),
                CustomTextField(controller: cityController, hintText: 'City'),
                const SizedBox(height: 16),
                CustomTextField(controller: phoneController, hintText: 'Phone'),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: passwordController,
                  hintText: 'Password',
                  obscureText: true,
                ),
                const SizedBox(height: 28),
                CustomButton(
                  width: double.infinity,
                  text: _isLoading ? 'Creating account...' : 'Signup',
                  onPressed: _isLoading ? null : _handleSignup,
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                  child: const Text('Already have an account? Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
