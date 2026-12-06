
import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _hidePassword = true;
  bool _hideConfirmPassword = true; 
  bool _consent = false;
  bool _loading = false;
  static const Color emerald = Color(0xFF174F46);
  static const Color ivory = Color(0xFFF8F6EF);
  static const Color sage = Color(0xFFE8EFE7);
  static const Color gold = Color(0xFFD6AD70);
  static const Color textDark = Color(0xFF263B34);
  static const Color textLight = Color(0xFF78847D);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  InputDecoration fieldDecoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFFA2AAA4),
        fontSize: 14,
      ),
      prefixIcon: Icon(icon, color: emerald, size: 21),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 17),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Color(0xFFE5E8E2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: emerald, width: 1.5),
      ),
    );
  }

  Widget fieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: textDark,
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: emerald,
      ),
    );
  }

  Future<void> createAccount() async {
    if (_nameController.text.trim().isEmpty ||
        _emailController.text.trim().isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      _showMessage('Please fill in all fields.');
      return;
    }
    if (!_emailController.text.trim().contains('@')) {
      _showMessage('Enter a valid email address.');
      return;
    }
    if (_passwordController.text.length < 8) {
      _showMessage('Password must be at least 8 characters.');
      return;
    }
    if (_passwordController.text != _confirmPasswordController.text) {
      _showMessage('Passwords do not match.');
      return;
    }
    if (!_consent) {
      _showMessage('Please accept the terms to continue.');
      return;
    }

    setState(() => _loading = true);
    try {
      await AuthService.register(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        consent: true,
        displayName: _nameController.text.trim(),
      );
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/assessment-intro');
    } on AuthException catch (e) {
      if (mounted) _showMessage(e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 27),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 18),

              // Back button
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: emerald,
                ),
              ),

              const SizedBox(height: 10),

              // Branding
              Center(
                child: Column(
                  children: [
                    Container(
                      height: 70,
                      width: 70,
                      decoration: BoxDecoration(
                        color: sage,
                        shape: BoxShape.circle,
                        border: Border.all(color: gold, width: 1.5),
                      ),
                      child: const Icon(
                        Icons.nights_stay_rounded,
                        color: emerald,
                        size: 35,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'USWAH',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 5,
                        color: emerald,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Begin your journey of growth',
                      style: TextStyle(
                        fontSize: 12,
                        color: textLight,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              const Text(
                'Create Your Account',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: emerald,
                ),
              ),

              const SizedBox(height: 9),

              const Text(
                'A new beginning starts with a sincere intention. '
                'Join Uswah and take your first step.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: textLight,
                ),
              ),

              const SizedBox(height: 26),

              fieldLabel('Full Name'),
              TextField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: fieldDecoration(
                  hint: 'Enter your full name',
                  icon: Icons.person_outline_rounded,
                ),
              ),

              const SizedBox(height: 19),

              fieldLabel('Email Address'),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: fieldDecoration(
                  hint: 'Enter your email address',
                  icon: Icons.email_outlined,
                ),
              ),

              const SizedBox(height: 19),

              fieldLabel('Password'),
              TextField(
                controller: _passwordController,
                obscureText: _hidePassword,
                decoration: fieldDecoration(
                  hint: 'Create a password (8+ characters)',
                  icon: Icons.lock_outline_rounded,
                  suffix: IconButton(
                    onPressed: () {
                      setState(() {
                        _hidePassword = !_hidePassword;
                      });
                    },
                    icon: Icon(
                      _hidePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: textLight,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 19),

              fieldLabel('Confirm Password'),
              TextField(
                controller: _confirmPasswordController,
                obscureText: _hideConfirmPassword,
                decoration: fieldDecoration(
                  hint: 'Re-enter your password',
                  icon: Icons.verified_user_outlined,
                  suffix: IconButton(
                    onPressed: () {
                      setState(() {
                        _hideConfirmPassword =
                            !_hideConfirmPassword;
                      });
                    },
                    icon: Icon(
                      _hideConfirmPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: textLight,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 29),
              
              CheckboxListTile(
                value: _consent,
                onChanged: (v) => setState(() => _consent = v ?? false),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'I agree to the terms and to how my data is used.',
                ),
              ),
              // Create account button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _loading ? null : createAccount,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: emerald,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Create Account',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 9),
                      Icon(Icons.arrow_forward_rounded, size: 20),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 23),

              // Login navigation
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    const Text(
                      'Already have an account? ',
                      style: TextStyle(
                        color: textLight,
                        fontSize: 13,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text(
                        'Sign In',
                        style: TextStyle(
                          color: emerald,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 27),

              Center(
                child: Column(
                  children: [
                    Container(
                      height: 1,
                      width: 55,
                      color: gold,
                    ),
                    const SizedBox(height: 13),
                    const Text(
                      'Grow with purpose. Live with ihsan.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: textLight,
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
