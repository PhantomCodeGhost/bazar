import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../providers/language_provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen>
    with TickerProviderStateMixin {
  int _currentStage = 0;
  Timer? _demoTimer;
  late AnimationController _pulseController;

  List<Map<String, dynamic>> _stages(LanguageProvider lang) => [
    {'title': lang.t('order_placed_stage'), 'icon': LucideIcons.circleCheck, 'time': '12:30 PM'},
    {'title': lang.t('packed_at_store'), 'icon': LucideIcons.package, 'time': '12:45 PM'},
    {'title': lang.t('out_for_delivery'), 'icon': LucideIcons.bike, 'time': '1:00 PM'},
    {'title': lang.t('nearby_stage'), 'icon': LucideIcons.mapPin, 'time': '1:10 PM'},
    {'title': lang.t('delivered_stage'), 'icon': LucideIcons.house, 'time': 'Est. 1:15 PM'},
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    // Simulate real-time progress for demo
    _demoTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (mounted && _currentStage < 4) {
        setState(() => _currentStage++);
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _demoTimer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  String _etaString(LanguageProvider lang) {
    if (_currentStage == 0) return '45 min';
    if (_currentStage == 1) return '30 min';
    if (_currentStage == 2) return '15 min';
    if (_currentStage == 3) return '5 min';
    return lang.t('delivered_status');
  }

  String _confidenceText(LanguageProvider lang) {
    if (_currentStage < 2) return lang.t('fast_delivery');
    if (_currentStage == 2) return lang.t('on_the_way');
    if (_currentStage == 3) return lang.t('arriving_soon');
    return lang.t('delivered_status');
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();
    final stages = _stages(lang);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // App bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 28),
                ),
                const SizedBox(width: 6),
                Text(lang.t('order_tracking'),
                    style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
                const Spacer(),
                Text('#BO-2026-0483',
                    style: AppTheme.tiny.copyWith(color: AppColors.greyDim)),
              ]),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Delivery Info Card ──────────────────────
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.greenAlpha(0.3)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.greenAlpha(0.05),
                            blurRadius: 20, spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(lang.t('delivery_eta'), style: AppTheme.label),
                                const SizedBox(height: 4),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 400),
                                  child: Text(
                                    _etaString(lang),
                                    key: ValueKey(_currentStage),
                                    style: AppTheme.headingLG.copyWith(color: AppColors.green),
                                  ),
                                ),
                              ],
                            ),
                            AnimatedBuilder(
                              animation: _pulseController,
                              builder: (_, child) => Opacity(
                                opacity: 0.7 + (_pulseController.value * 0.3),
                                child: child,
                              ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppColors.greenAlpha(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: AppColors.greenAlpha(0.4)),
                                ),
                                child: Row(children: [
                                  Icon(LucideIcons.zap, size: 14, color: AppColors.green),
                                  const SizedBox(width: 6),
                                  Text(_confidenceText(lang),
                                      style: AppTheme.bodyXS.copyWith(
                                          color: AppColors.green,
                                          fontWeight: FontWeight.w600)),
                                ]),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Divider(color: AppColors.border),
                        const SizedBox(height: 12),
                        Row(children: [
                          Icon(LucideIcons.store, size: 20, color: AppColors.green),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(lang.t('origin'), style: AppTheme.tiny),
                                Text('Ramesh Organic Farm',
                                    style: AppTheme.bodySM.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.white)),
                              ],
                            ),
                          ),
                          // Animated arrow
                          AnimatedBuilder(
                            animation: _pulseController,
                            builder: (_, __) => Transform.translate(
                              offset: Offset(_pulseController.value * 4, 0),
                              child: Icon(LucideIcons.arrowRight,
                                  size: 16, color: AppColors.greenAlpha(0.5)),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(lang.t('destination'), style: AppTheme.tiny),
                                Text('Priya Sharma',
                                    style: AppTheme.bodySM.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.white)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Icon(LucideIcons.house, size: 20, color: AppColors.teal),
                        ]),
                      ]),
                    ),
                    const SizedBox(height: 20),

                    // ── Hyperlocal badges ───────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _badge(LucideIcons.mapPin, '1.2 ${lang.t('km_away')}'),
                        const SizedBox(width: 8),
                        _badge(LucideIcons.store, lang.t('nearby_retailer')),
                        const SizedBox(width: 8),
                        _badge(LucideIcons.zap, lang.t('fast_delivery')),
                      ],
                    ),
                    const SizedBox(height: 28),

                    // ── Animated Metro-Style Timeline ───────────
                    Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: Column(
                        children: List.generate(stages.length, (index) {
                          final isCompleted = index <= _currentStage;
                          final isActive = index == _currentStage;
                          final isLast = index == stages.length - 1;

                          return _TimelineNode(
                            title: stages[index]['title'],
                            time: stages[index]['time'],
                            icon: stages[index]['icon'],
                            isActive: isActive,
                            isCompleted: isCompleted,
                            isLast: isLast,
                            pulseAnimation: _pulseController,
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.cardHi,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(children: [
        Icon(icon, size: 10, color: AppColors.greyDim),
        const SizedBox(width: 4),
        Text(text, style: AppTheme.tiny.copyWith(color: AppColors.grey, fontSize: 8)),
      ]),
    );
  }
}

class _TimelineNode extends StatelessWidget {
  final String title;
  final String time;
  final IconData icon;
  final bool isActive;
  final bool isCompleted;
  final bool isLast;
  final AnimationController pulseAnimation;

  const _TimelineNode({
    required this.title,
    required this.time,
    required this.icon,
    required this.isActive,
    required this.isCompleted,
    required this.isLast,
    required this.pulseAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Metro node indicator ──────────────────────
          SizedBox(
            width: 40,
            child: Column(
              children: [
                // Glowing active node / completed / inactive
                isActive
                    ? AnimatedBuilder(
                        animation: pulseAnimation,
                        builder: (_, __) {
                          final glow = 8 + (pulseAnimation.value * 8);
                          return Container(
                            width: 34, height: 34,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.greenAlpha(0.15),
                              border: Border.all(color: AppColors.green, width: 2),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.greenAlpha(0.5),
                                  blurRadius: glow, spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Center(
                              child: Icon(icon, size: 16, color: AppColors.green),
                            ),
                          );
                        },
                      )
                    : AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeOutCubic,
                        width: isCompleted ? 30 : 26,
                        height: isCompleted ? 30 : 26,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isCompleted ? AppColors.greenAlpha(0.12) : AppColors.bg,
                          border: Border.all(
                            color: isCompleted
                                ? AppColors.greenAlpha(0.5)
                                : AppColors.greyDim,
                            width: isCompleted ? 1.5 : 1,
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            isCompleted ? LucideIcons.check : icon,
                            size: isCompleted ? 14 : 12,
                            color: isCompleted ? AppColors.green : AppColors.greyDim,
                          ),
                        ),
                      ),
                // Neon connecting line
                if (!isLast)
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOutCubic,
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColors.greenAlpha(0.6)
                            : AppColors.border,
                        borderRadius: BorderRadius.circular(1),
                        boxShadow: isCompleted
                            ? [
                                BoxShadow(
                                  color: AppColors.greenAlpha(0.3),
                                  blurRadius: 4,
                                ),
                              ]
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          // ── Content ──────────────────────────────────
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(bottom: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutCubic,
                    style: AppTheme.bodyMD.copyWith(
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive
                          ? AppColors.white
                          : (isCompleted ? AppColors.white : AppColors.greyDim),
                      fontSize: isActive ? 14 : 12,
                    ),
                    child: Text(title),
                  ),
                  const SizedBox(height: 4),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutCubic,
                    style: AppTheme.bodyXS.copyWith(
                      color: isActive
                          ? AppColors.green
                          : (isCompleted ? AppColors.grey : AppColors.greyDim),
                    ),
                    child: Text(time),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
