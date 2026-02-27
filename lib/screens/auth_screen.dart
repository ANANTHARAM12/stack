import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF070912), // Dark Navy Background
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTopBar(),
            const SizedBox(height: 60),
            _buildHeroSection(),
            const SizedBox(height: 40),
            _buildAuthCard(auth),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(4),
                child: const Icon(Icons.pie_chart, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 10),
              const Text(
                'SentimentAI',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Flexible(
            child: Wrap(
              spacing: 20.0,
              runSpacing: 10.0,
              alignment: WrapAlignment.end,
              children: [
                _buildNavText('Features'),
                _buildNavText('Pricing'),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Book Demo',
                    style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildNavText(String text) {
    return Text(
      text,
      style: const TextStyle(color: Colors.grey, fontSize: 14),
    );
  }

  Widget _buildHeroSection() {
    return Center(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1D2D),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
            ),
            child: const Text(
              'New: BERT-Enhanced Analysis Engine v3.0',
              style: TextStyle(color: Colors.blueAccent, fontSize: 12),
            ),
          ),
          const SizedBox(height: 30),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: -1.5,
              ),
              children: [
                const TextSpan(text: 'Unlock the '),
                WidgetSpan(
                  child: RepaintBoundary(
                    child: ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Color(0xFF647BFF), Color(0xFF7DFFFF)],
                      ).createShader(bounds),
                      child: const Text(
                        'Hidden Emotions',
                        style: TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const TextSpan(text: ' Behind\nYour Content.'),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Advanced AI-powered sentiment intelligence for elite creators.\nTranslate thousands of comments into actionable strategic insights in seconds.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF8A8F9E),
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthCard(AuthProvider auth) {
    return Container(
      width: 450,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF0F121E),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF1E2235), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFF070912),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                _buildTabButton('Log In', isLogin),
                _buildTabButton('Create Account', !isLogin),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Text(
            isLogin ? 'Professional Email' : 'Register Email',
            style: const TextStyle(color: Color(0xFF8A8F9E), fontSize: 13),
          ),
          const SizedBox(height: 10),
          _buildTextField(
            controller: _emailController,
            hint: 'email@example.com',
            icon: Icons.alternate_email,
          ),
          const SizedBox(height: 25),
          const Text(
            'Password',
            style: TextStyle(color: Color(0xFF8A8F9E), fontSize: 13),
          ),
          const SizedBox(height: 10),
          _buildTextField(
            controller: _passwordController,
            hint: '••••••',
            icon: Icons.lock_outline,
            isObscure: true,
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5369FF),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              onPressed: auth.isLoading ? null : _handleAuth,
              child: auth.isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isLogin ? 'Access Intelligence Dashboard' : 'Ready to Start',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 10),
                        const Icon(Icons.arrow_forward_rounded, size: 20),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, bool active) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => isLogin = (title == 'Log In')),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF5369FF).withOpacity(0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              color: active ? const Color(0xFF5369FF) : const Color(0xFF4A4E69),
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isObscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isObscure,
      style: const TextStyle(color: Colors.white, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF4A4E69)),
        filled: true,
        fillColor: const Color(0xFF1E2235),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF2A2E45), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF5369FF), width: 1),
        ),
      ),
    );
  }

  Future<void> _handleAuth() async {
    final auth = context.read<AuthProvider>();
    if (isLogin) {
      final success = await auth.login(_emailController.text, _passwordController.text);
      if (!success && mounted) {
        _showSnackbar('Login Failed. Please check your credentials.');
      }
    } else {
      final error = await auth.signup(_emailController.text, _passwordController.text);
      if (error == null && mounted) {
        _showSnackbar('Signup Successful! You can now log in.');
        setState(() => isLogin = true);
      } else if (mounted) {
        _showSnackbar(error ?? 'Signup Failed');
      }
    }
  }

  void _showSnackbar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: const Color(0xFF1E2235),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
