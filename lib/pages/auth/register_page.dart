import 'package:flutter/material.dart';
import '../../app_localizations.dart';
import '../../services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;
  String _userType = 'Buyer';
  bool _isLoading = false;
  bool _obscurePassword = true;
  String selectedRole = "buyer";

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background with fallback
          Positioned.fill(
            child: Image.asset(
              'assets/images/register_bg.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: Colors.grey[200]),
            ),
          ),

          // Content
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo with fallback
                  Image.asset(
                    'assets/images/app_logo.png',
                    height: 80,
                    errorBuilder: (_, __, ___) =>
                    const Icon(Icons.person_add, size: 60, color: Colors.white),
                  ),
                  const SizedBox(height: 20),

                  // Registration Card
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            // Register As Section
                            Text(
                              AppTranslations.translate(context, 'register_as') ?? 'Register as:',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Radio(
                                  value: "buyer",
                                  groupValue: selectedRole,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedRole = value!;
                                    });
                                  },
                                ),
                                Text("Buyer"),

                                Radio(
                                  value: "seller",
                                  groupValue: selectedRole,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedRole = value!;
                                    });
                                  },
                                ),
                                Text("Seller"),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Email Field
                            TextFormField(
                              controller: _emailController,
                              style: const TextStyle(color: Colors.black),
                              cursorColor: Colors.black,
                              decoration: InputDecoration(
                                labelText: AppTranslations.translate(context, 'email') ?? 'Email',
                                prefixIcon: const Icon(Icons.email),
                                border: const OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppTranslations.translate(context, 'enter_email') ?? 'Please enter email';
                                }
                                if (!value.contains('@')) {
                                  return AppTranslations.translate(context, 'valid_email') ?? 'Please enter valid email';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),

                            // Password Field
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              style: const TextStyle(color: Colors.black),
                              cursorColor: Colors.black,
                              decoration: InputDecoration(
                                labelText: AppTranslations.translate(context, 'password') ?? 'Password',
                                prefixIcon: const Icon(Icons.lock),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Icons.visibility : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                                border: const OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppTranslations.translate(context, 'enter_password') ?? 'Please enter password';
                                }
                                if (value.length < 6) {
                                  return AppTranslations.translate(context, 'password_length') ?? 'Password too short';
                                }

                                return null;
                              },
                            ),

                            if (selectedRole == "seller") ...[
                              SizedBox(height: 16),

                              TextField(
                                decoration: InputDecoration(labelText: "Land Location"),
                              ),

                              TextField(
                                decoration: InputDecoration(labelText: "Land Area"),
                              ),
                            ],

                            const SizedBox(height: 16),

                            // Confirm Password
                            TextFormField(
                              controller: _confirmPasswordController,
                              obscureText: _obscurePassword,
                              style: const TextStyle(color: Colors.black),
                              cursorColor: Colors.black,
                              decoration: InputDecoration(
                                labelText: AppTranslations.translate(context, 'confirm_password') ?? 'Confirm Password',
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword ? Icons.visibility : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                                border: const OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppTranslations.translate(context, 'password_mismatch') ?? 'Passwords do not match';
                                }
                                if (value != _passwordController.text) {
                                  return AppTranslations.translate(context, 'password_mismatch') ?? 'Passwords do not match';
                                }
                                return null;
                              },



                            ),
                            const SizedBox(height: 24),

                            // Continue Button
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _submitForm,
                                child: _isLoading
                                    ? const CircularProgressIndicator()
                                    : Text(AppTranslations.translate(context, 'continue') ?? 'Continue'),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Login Option
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  AppTranslations.translate(context, 'already_have_account') ?? 'Already have an account?',
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(context, '/login');
                                  },
                                  child: Text(
                                    AppTranslations.translate(context, 'login') ?? 'Login',
                                  ),
                                ),
                              ],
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
        ],
      ),
    );
  }

  Future<void> registerUser(String email, String password) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      print("Registration Successful");
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('Password should be at least 6 characters');
      }
      else if (e.code == 'email-already-in-use') {
        print('Email already registered');
      }
      else if (e.code == 'invalid-email') {
        print('Invalid email format');
      }
    }
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      try {
        await AuthService.register(_emailController.text, _passwordController.text, _userType);

        if (_userType == 'Seller') {
          if (mounted) Navigator.pushNamed(context, '/sellerForm');
        } else {
          if (mounted) Navigator.pushReplacementNamed(context, '/home');
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }
}