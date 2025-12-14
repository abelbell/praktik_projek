import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  static const Color creamColor = Color(0xFFFDD096);

  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  // ========== FUNGSI LOGIN BARU (KONEK KE API) ==========
  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      final success = await authProvider.login(
        email: _emailController.text.trim(),
        password: _passController.text,
      );

      if (success && mounted) {
        // Login berhasil, navigate ke home
        Navigator.pushReplacementNamed(context, '/home');
      } else if (mounted) {
        // Login gagal, tampilkan error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.errorMessage ?? 'Login failed'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    }
  }
  // ========================================================

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final authProvider = Provider.of<AuthProvider>(context); // ← TAMBAHKAN INI

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Stack(
            children: [
              // === BACKGROUND IMAGE ===
              SizedBox(
                height: height * 0.35,
                width: double.infinity,
                child: Image.asset(
                  'assets/images/signin.png',
                  fit: BoxFit.cover,
                ),
              ),

              // === WHITE CARD (OVERLAP LENGKUNG) ===
              Container(
                margin: EdgeInsets.only(top: height * 0.3),
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                ),
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                child: Form( // ← TAMBAHKAN Form
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Sign In To Your Account',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'TomatoGrotesk',
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Welcome Back. You\'ve Been Missed!',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 15,
                          fontFamily: 'TomatoGrotesk',
                        ),
                      ),
                      const SizedBox(height: 28),

                      // EMAIL FIELD
                      _buildLabel('Email Address', isRequired: true),
                      const SizedBox(height: 8),
                      _buildTextField(
                        _emailController,
                        hint: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!value.contains('@')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // PASSWORD FIELD
                      _buildLabel('Password', isRequired: true),
                      const SizedBox(height: 8),
                      _buildTextField(
                        _passController,
                        hint: 'Enter your password',
                        isPassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),

                      // Forgot Password
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/forgot'),
                          child: const Text(
                            'Forgot Password?',
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: 'TomatoGrotesk',
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // SIGN IN BUTTON (UPDATED DENGAN LOADING)
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: authProvider.isLoading ? null : _handleLogin, // ← UPDATE
                          style: ElevatedButton.styleFrom(
                            backgroundColor: creamColor,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: authProvider.isLoading // ← TAMBAHKAN LOADING
                              ? const SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: Colors.black,
                                  ),
                                )
                              : const Text(
                                  'Sign In',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    fontFamily: 'TomatoGrotesk',
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // OR CONTINUE WITH
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey.shade800)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'Or Continue With',
                              style: TextStyle(
                                color: Colors.grey.shade800,
                                fontSize: 14,
                                fontFamily: 'TomatoGrotesk',
                              ),
                            ),
                          ),
                          Expanded(child: Divider(color: Colors.grey.shade800)),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // GOOGLE & APPLE BUTTONS
                      Column(
                        children: [
                          _socialButton(
                            icon: Image.asset(
                              'assets/images/google.png',
                              height: 20,
                              width: 20,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.g_mobiledata, size: 20),
                            ),
                            text: 'Sign In With Google',
                          ),
                          const SizedBox(height: 12),
                          _socialButton(
                            icon: const Icon(Icons.apple,
                                color: Colors.black, size: 26),
                            text: 'Sign In With Apple',
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // CREATE ACCOUNT
                      Center(
                        child: TextButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/register'),
                          child: RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                color: Colors.black87,
                                fontSize: 15,
                                fontFamily: 'TomatoGrotesk',
                              ),
                              children: [
                                TextSpan(text: 'Not a member? '),
                                TextSpan(
                                  text: 'Create an account',
                                  style: TextStyle(
                                    color: creamColor,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // ========== INFO DEMO ACCOUNT (OPSIONAL) ==========
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blue.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.info_outline, 
                                  size: 18, 
                                  color: Colors.blue.shade700
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Demo Account:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'TomatoGrotesk',
                                    color: Colors.blue.shade900,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Email: admin@lensmart.com',
                              style: TextStyle(
                                fontSize: 13,
                                fontFamily: 'TomatoGrotesk',
                                color: Colors.blue.shade800,
                              ),
                            ),
                            Text(
                              'Password: password123',
                              style: TextStyle(
                                fontSize: 13,
                                fontFamily: 'TomatoGrotesk',
                                color: Colors.blue.shade800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // ==================================================

                      SizedBox(height: MediaQuery.of(context).padding.bottom + 4),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text, {bool isRequired = false}) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontFamily: 'TomatoGrotesk',
          fontSize: 14,
          color: Colors.black87,
        ),
        children: [
          TextSpan(text: text),
          if (isRequired)
            const TextSpan(
              text: ' *',
              style: TextStyle(color: Colors.red),
            ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller, {
    required String hint,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator, // ← TAMBAHKAN VALIDATOR
  }) {
    return TextFormField( // ← GANTI TextField JADI TextFormField
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator, // ← TAMBAHKAN INI
      style: const TextStyle(fontFamily: 'TomatoGrotesk'),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: Colors.grey.shade400,
          fontFamily: 'TomatoGrotesk',
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
              const BorderSide(color: creamColor, width: 1.5),
        ),
        errorBorder: OutlineInputBorder( // ← TAMBAHKAN ERROR BORDER
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
    );
  }

  Widget _socialButton({
    required Widget icon,
    required String text,
  }) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(
                fontFamily: 'TomatoGrotesk',
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}