import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/badge_widget.dart';
import '../utils/snackbar_util.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> _pickImage(AuthProvider auth) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (image != null) {
      auth.updateProfile(profileImage: image.path);
      if (mounted) CustomSnackBar.show(context, 'Profile picture updated');
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final lang = context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.pop(context),
              child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 28)),
            const SizedBox(width: 6),
            Text(lang.t('profile'), style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
            const Spacer(),
            GestureDetector(
              onTap: () async {
                final nameCtrl = TextEditingController(text: auth.fullName);
                final phoneCtrl = TextEditingController(text: auth.phone);
                
                await showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: AppColors.cardHi,
                    title: Text('Edit Profile', style: AppTheme.headingSM),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextField(
                          controller: nameCtrl,
                          style: AppTheme.bodyMD,
                          decoration: const InputDecoration(labelText: 'Full Name'),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: phoneCtrl,
                          style: AppTheme.bodyMD,
                          decoration: const InputDecoration(labelText: 'Phone Number'),
                        ),
                      ],
                    ),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: AppTheme.bodySM.copyWith(color: AppColors.grey))),
                      TextButton(
                        onPressed: () {
                          auth.updateProfile(fullName: nameCtrl.text, phone: phoneCtrl.text);
                          Navigator.pop(context);
                          CustomSnackBar.show(context, 'Profile updated');
                        }, 
                        child: Text('Save', style: AppTheme.bodySM.copyWith(color: AppColors.green))
                      ),
                    ],
                  )
                );
              },
              child: Icon(LucideIcons.pencil, size: 16, color: AppColors.grey),
            ),
          ]),
        ),
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(children: [
            // Avatar
            GestureDetector(
              onTap: () => _pickImage(auth),
              child: Container(width: 80, height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.greenAlpha(0.3), width: 2),
                  gradient: auth.profileImage == null 
                    ? LinearGradient(colors: [AppColors.greenAlpha(0.65), AppColors.tealAlpha(0.65)])
                    : null,
                  image: auth.profileImage != null 
                    ? DecorationImage(image: FileImage(File(auth.profileImage!)), fit: BoxFit.cover)
                    : null,
                ),
                child: auth.profileImage == null 
                  ? Center(child: Text(auth.fullName.isNotEmpty ? auth.fullName[0] : 'P', style: AppTheme.headingLG.copyWith(color: Colors.black, fontWeight: FontWeight.w700)))
                  : null,
              ),
            ),
            const SizedBox(height: 12),
            Text(auth.fullName, style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600)),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(LucideIcons.mail, size: 12), const SizedBox(width: 4), Text(auth.email, style: AppTheme.bodyXS),
              const Text(' · '),
              const Icon(LucideIcons.smartphone, size: 12), const SizedBox(width: 4), Text(auth.phone, style: AppTheme.bodyXS),
            ]),
            const SizedBox(height: 6),
            StatusBadge(label: '✓ ${auth.isCustomer ? "Customer" : "Retailer"}', color: AppColors.green),
            const SizedBox(height: 16),
            // Language section
            Align(alignment: Alignment.centerLeft, child: Text(lang.t('language'), style: AppTheme.label)),
            const SizedBox(height: 8),
            _card([
              Row(children: [
                const Icon(LucideIcons.globe, size: 16), const SizedBox(width: 10),
                Expanded(child: Text(lang.t('app_language'), style: AppTheme.bodyMD)),
                Text('${lang.selected.native} ▾', style: AppTheme.bodySM.copyWith(color: AppColors.green, fontWeight: FontWeight.w600)),
              ]),
              Divider(color: AppColors.border, height: 16),
              Wrap(spacing: 6, runSpacing: 6, children: List.generate(
                LanguageProvider.languages.length,
                (i) => GestureDetector(
                  onTap: () => lang.select(i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
                      color: i == lang.selectedIndex ? AppColors.greenAlpha(0.1) : null,
                      border: Border.all(color: i == lang.selectedIndex ? AppColors.greenAlpha(0.4) : AppColors.border)),
                    child: Text(LanguageProvider.languages[i].native,
                      style: AppTheme.tiny.copyWith(fontSize: 9,
                        color: i == lang.selectedIndex ? AppColors.green : AppColors.grey)),
                  ),
                ),
              )),
            ]),
            const SizedBox(height: 12),
            // Account section
            Align(alignment: Alignment.centerLeft, child: Text(lang.t('account'), style: AppTheme.label)),
            const SizedBox(height: 8),
            _menuItem(
                auth.isRetailer ? LucideIcons.history : LucideIcons.package,
                auth.isRetailer ? 'Transaction History' : lang.t('my_orders'),
                onTap: () {
                  if (auth.isRetailer) {
                    Navigator.pushNamed(context, '/transaction_history');
                  } else {
                    Navigator.pushNamed(context, '/order_tracking');
                  }
                }
            ),
            if (!auth.isRetailer)
              _menuItem(LucideIcons.heart, lang.t('saved_products'), onTap: () {
                Navigator.pushNamed(context, '/saved_products');
              }),
            _menuItem(LucideIcons.mapPin, lang.t('addresses'), onTap: () {
              Navigator.pushNamed(context, '/addresses');
            }),
            if (auth.isRetailer)
              _menuItem(LucideIcons.qrCode, 'My Store QR Code', onTap: () => _showQRCodeDialog(context, auth)),

            Container(
              margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border)),
              child: Row(children: [
                const Icon(LucideIcons.moon, size: 16), const SizedBox(width: 10),
                Expanded(child: Text(lang.t('light_mode'), style: AppTheme.bodyMD)),
                Switch(
                  value: context.watch<ThemeProvider>().isLightMode,
                  onChanged: (v) => context.read<ThemeProvider>().toggleTheme(),
                  activeTrackColor: AppColors.greenAlpha(0.5),
                  thumbColor: WidgetStatePropertyAll(AppColors.green),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            PrimaryButton(icon: LucideIcons.logOut, label: lang.t('sign_out'), isRed: true, fontSize: 12,
              onTap: () { auth.logout(); Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false); }),
          ]),
        )),
        BottomNavBar(currentIndex: 4, isRetailer: auth.isRetailer, onTap: (i) {
          final home = auth.isCustomer ? '/customer_home' : '/retailer_home';
          if (i == 0) Navigator.pushReplacementNamed(context, home);
          if (i == 1) Navigator.pushNamed(context, auth.isCustomer ? '/search' : '/manage_orders');
          if (i == 2) Navigator.pushNamed(context, auth.isCustomer ? '/cart' : '/add_product');
          if (i == 3) Navigator.pushNamed(context, auth.isCustomer ? '/order_tracking' : '/transaction_history');
        }),
      ])),
    );
  }

  Widget _card(List<Widget> children) => Container(
    width: double.infinity, padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.border)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children));

  Widget _menuItem(IconData iconData, String label, {VoidCallback? onTap}) => GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border)),
      child: Row(children: [
        Icon(iconData, size: 16), const SizedBox(width: 10),
        Expanded(child: Text(label, style: AppTheme.bodyMD)),
        Icon(LucideIcons.chevronRight, size: 16, color: AppColors.greyDim),
      ]),
    ),
  );

  void _showQRCodeDialog(BuildContext context, AuthProvider auth) {
    String currentUpi = auth.upiId;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) {
          return Dialog(
            backgroundColor: AppColors.cardHi,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Store QR Code', style: AppTheme.headingSM),
                  const SizedBox(height: 8),
                  Text('Scan to pay at ${auth.location}', textAlign: TextAlign.center, style: AppTheme.bodySM.copyWith(color: AppColors.grey)),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: QrImageView(
                      data: 'upi://pay?pa=$currentUpi&pn=${auth.fullName}',
                      version: QrVersions.auto,
                      size: 160.0,
                      backgroundColor: Colors.white,
                      eyeStyle: const QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: Colors.black,
                      ),
                      dataModuleStyle: const QrDataModuleStyle(
                        dataModuleShape: QrDataModuleShape.square,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('UPI ID: ', style: AppTheme.bodySM.copyWith(color: AppColors.grey)),
                      Expanded(child: Text(currentUpi, style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600, color: AppColors.green), overflow: TextOverflow.ellipsis)),
                      GestureDetector(
                        onTap: () async {
                          // Simple edit dialog
                          TextEditingController tc = TextEditingController(text: currentUpi);
                          String? newUpi = await showDialog<String>(
                            context: context,
                            builder: (context) => AlertDialog(
                              backgroundColor: AppColors.card,
                              title: Text('Edit UPI ID', style: AppTheme.headingSM),
                              content: TextField(
                                controller: tc,
                                style: AppTheme.bodyMD,
                                decoration: const InputDecoration(
                                  hintText: 'Enter UPI ID',
                                ),
                              ),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: AppTheme.bodySM.copyWith(color: AppColors.grey))),
                                TextButton(onPressed: () => Navigator.pop(context, tc.text), child: Text('Save', style: AppTheme.bodySM.copyWith(color: AppColors.green))),
                              ],
                            ),
                          );
                          if (newUpi != null && newUpi.isNotEmpty) {
                            auth.setUpiId(newUpi);
                            setStateDialog(() => currentUpi = newUpi);
                          }
                        },
                        child: Icon(LucideIcons.pencil, size: 16, color: AppColors.greyDim),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    icon: LucideIcons.download,
                    label: 'Save QR Code',
                    onTap: () {
                      Navigator.pop(context);
                      CustomSnackBar.show(context, 'QR Code saved to gallery');
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
