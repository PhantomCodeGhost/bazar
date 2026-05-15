import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../providers/language_provider.dart';
import '../widgets/primary_button.dart';

class LanguageSelectScreen extends StatelessWidget {
  const LanguageSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Step indicator
              Text(
                'STEP 1 OF 2',
                style: AppTheme.label.copyWith(
                  color: AppColors.green, letterSpacing: 2.5,
                  fontSize: 9,
                ),
              ),
              const SizedBox(height: 10),
              Text(lang.t('choose_language'), style: AppTheme.headingMD),
              const SizedBox(height: 4),
              Text(
                lang.t('choose_language_sub'),
                style: AppTheme.bodyMD.copyWith(color: AppColors.grey),
              ),
              const SizedBox(height: 24),
              // Language grid
              Expanded(
                child: Consumer<LanguageProvider>(
                  builder: (_, lang, __) {
                    return GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        childAspectRatio: 2.2,
                      ),
                      itemCount: LanguageProvider.languages.length,
                      itemBuilder: (_, i) {
                        final l = LanguageProvider.languages[i];
                        final selected = i == lang.selectedIndex;
                        return GestureDetector(
                          onTap: () => lang.select(i),
                          child: Container(
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.greenAlpha(0.08)
                                  : AppColors.card,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: selected
                                    ? AppColors.greenAlpha(0.5)
                                    : AppColors.border,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  l.native,
                                  style: AppTheme.bodyLG.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: selected
                                        ? AppColors.green
                                        : AppColors.white,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l.english,
                                  style: AppTheme.tiny.copyWith(
                                    letterSpacing: 1, fontSize: 9,
                                    color: selected
                                        ? AppColors.greenAlpha(0.6)
                                        : AppColors.greyDim,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: lang.t('continue_btn'),
                fontSize: 12,
                onTap: () => Navigator.pushReplacementNamed(context, '/role'),
              ),
              const SizedBox(height: 10),
              Text(
                lang.t('change_anytime'),
                style: AppTheme.tiny.copyWith(fontSize: 9, letterSpacing: 0.5),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
