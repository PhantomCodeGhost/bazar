import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../widgets/primary_button.dart';
import '../widgets/entrance_animation.dart';
import '../widgets/input_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../providers/language_provider.dart';
import '../services/supabase_service.dart';
import '../utils/snackbar_util.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController(text: 'priya@gmail.com');
  final _passwordController = TextEditingController(text: 'password123');
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    // ── Pre-checks ───────────────────────────────────────
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      CustomSnackBar.show(context, 'Please enter email and password', isError: true);
      return;
    }

    setState(() => _isLoading = true);
    final auth = context.read<AuthProvider>();
    final email = _emailController.text.trim();

    try {
      // ── Actual Supabase Login ────────────────────────────
      final response = await SupabaseService.signIn(
        email,
        _passwordController.text.trim(),
      );

      if (mounted) {
        if (response.user != null) {
          auth.login();
          final route = auth.role == UserRole.customer ? '/customer_home' : '/retailer_home';
          Navigator.pushReplacementNamed(context, route);
        } else {
          CustomSnackBar.show(context, 'Login failed', isError: true);
        }
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.show(context, 'Error: ${e.toString()}', isError: true);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 64),
              // Logo
              Center(
                child: Container(
                  width: 64, height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.card,
                    border: Border.all(color: AppColors.greenAlpha(0.3), width: 2),
                  ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/logo.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Center(
                          child: Text('🛒', style: TextStyle(fontSize: 28)),
                        ),
                      ),
                    ),
                ),
              ),
              const SizedBox(height: 32),
              EntranceAnimation(
                delay: const Duration(milliseconds: 100),
                child: Text(lang.t('welcome_back'), style: AppTheme.headingXL),
              ),
              const SizedBox(height: 8),
              EntranceAnimation(
                delay: const Duration(milliseconds: 200),
                child: Text(lang.t('sign_in_to_account'),
                    style: AppTheme.bodyMD.copyWith(color: AppColors.grey)),
              ),
              const SizedBox(height: 32),

              // Mobile / Email field
              EntranceAnimation(
                delay: const Duration(milliseconds: 300),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(lang.t('mobile_or_email'), style: AppTheme.label),
                    const SizedBox(height: 10),
                    InputField(
                      iconData: LucideIcons.smartphone,
                      text: '+91 98765 43210',
                      isActive: true,
                      controller: _emailController,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Password field
              EntranceAnimation(
                delay: const Duration(milliseconds: 400),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(lang.t('password'), style: AppTheme.label),
                    const SizedBox(height: 10),
                    InputField(
                      iconData: LucideIcons.lock,
                      text: '••••••••',
                      isActive: false,
                      isPassword: true,
                      controller: _passwordController,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              EntranceAnimation(
                delay: const Duration(milliseconds: 500),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      CustomSnackBar.show(context, lang.t('coming_soon'));
                    },
                    child: Text(lang.t('forgot_password'),
                        style: AppTheme.bodySM.copyWith(color: AppColors.green, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              EntranceAnimation(
                delay: const Duration(milliseconds: 600),
                child: PrimaryButton(
                  icon: LucideIcons.key,
                  label: _isLoading ? '...' : lang.t('login'),
                  fontSize: 14,
                  onTap: _isLoading ? null : _handleLogin,
                ),
              ),
              const SizedBox(height: 24),
              EntranceAnimation(
                delay: const Duration(milliseconds: 700),
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(lang.t('new_here'), style: AppTheme.bodySM),
                      const SizedBox(width: 4),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/register');
                        },
                        child: Text(lang.t('create_account'),
                            style: AppTheme.bodySM
                                .copyWith(color: AppColors.green, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
