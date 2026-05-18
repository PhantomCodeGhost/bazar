import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../widgets/primary_button.dart';
import '../widgets/input_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../providers/language_provider.dart';
import '../services/supabase_service.dart';
import '../utils/snackbar_util.dart';
import '../widgets/entrance_animation.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _storeNameController = TextEditingController();
  final _addressController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _storeNameController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    final auth = context.read<AuthProvider>();

    if (_emailController.text.isEmpty || _passwordController.text.isEmpty || _nameController.text.isEmpty) {
      CustomSnackBar.show(context, 'Please fill all required fields', isError: true);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final roleStr = auth.role == UserRole.customer ? 'customer' : 'retailer';
      final response = await SupabaseService.signUp(
        _emailController.text.trim(),
        _passwordController.text.trim(),
        _nameController.text.trim(),
        roleStr,
        storeName: auth.isRetailer ? _storeNameController.text.trim() : null,
        address: auth.isRetailer ? _addressController.text.trim() : null,
      );

      if (mounted) {
        if (response.user != null) {
          auth.login(); // Simulate login in provider
          auth.updateProfile(
            fullName: _nameController.text.trim(),
            email: _emailController.text.trim(),
            storeName: auth.isRetailer ? _storeNameController.text.trim() : null,
          );
          
          Navigator.pushReplacementNamed(
            context,
            auth.role == UserRole.customer ? '/customer_home' : '/retailer_home',
          );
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
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(LucideIcons.arrowLeft, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(lang.t('create_account'), style: AppTheme.headingXL),
              const SizedBox(height: 8),
              Text(
                auth.isRetailer ? lang.t('retailer_desc') : lang.t('customer_desc'),
                style: AppTheme.bodyMD.copyWith(color: AppColors.grey),
              ),
              const SizedBox(height: 32),

              // Full Name
              Text(lang.t('full_name'), style: AppTheme.label),
              const SizedBox(height: 10),
              EntranceAnimation(
                delay: const Duration(milliseconds: 100),
                child: InputField(
                  iconData: LucideIcons.user,
                  text: 'John Doe',
                  isActive: true,
                  controller: _nameController,
                ),
              ),
              const SizedBox(height: 16),

              // Email
              Text(lang.t('mobile_or_email'), style: AppTheme.label),
              const SizedBox(height: 10),
              EntranceAnimation(
                delay: const Duration(milliseconds: 200),
                child: InputField(
                  iconData: LucideIcons.mail,
                  text: 'example@email.com',
                  isActive: true,
                  controller: _emailController,
                ),
              ),
              const SizedBox(height: 16),

              // Password
              Text(lang.t('password'), style: AppTheme.label),
              const SizedBox(height: 10),
              EntranceAnimation(
                delay: const Duration(milliseconds: 300),
                child: InputField(
                  iconData: LucideIcons.lock,
                  text: '••••••••',
                  isActive: false,
                  isPassword: true,
                  controller: _passwordController,
                ),
              ),
              const SizedBox(height: 16),

              if (auth.isRetailer) ...[
                // Store Name
                Text(lang.t('store_name'), style: AppTheme.label),
                const SizedBox(height: 10),
                EntranceAnimation(
                  delay: const Duration(milliseconds: 400),
                  child: InputField(
                    iconData: LucideIcons.store,
                    text: 'My Farm Store',
                    isActive: true,
                    controller: _storeNameController,
                  ),
                ),
                const SizedBox(height: 16),

                // Address
                Text(lang.t('address'), style: AppTheme.label),
                const SizedBox(height: 10),
                EntranceAnimation(
                  delay: const Duration(milliseconds: 500),
                  child: InputField(
                    iconData: LucideIcons.mapPin,
                    text: '123, Street Name, City',
                    isActive: true,
                    controller: _addressController,
                  ),
                ),
                const SizedBox(height: 16),
              ],

              const SizedBox(height: 16),
              PrimaryButton(
                icon: LucideIcons.userPlus,
                label: _isLoading ? '...' : lang.t('sign_up'),
                fontSize: 14,
                onTap: _isLoading ? null : _handleRegister,
              ),
              
              const SizedBox(height: 24),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(lang.t('already_have_account'), style: AppTheme.bodySM),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                      child: Text(lang.t('login'),
                          style: AppTheme.bodySM
                              .copyWith(color: AppColors.green, fontWeight: FontWeight.w600)),
                    ),
                  ],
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
