import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../models/order.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/badge_widget.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/auth_provider.dart';

class ManageOrdersScreen extends StatefulWidget {
  const ManageOrdersScreen({super.key});
  @override
  State<ManageOrdersScreen> createState() => _ManageOrdersScreenState();
}

class _ManageOrdersScreenState extends State<ManageOrdersScreen> {
  int _tab = 0;

  List<Order> get _filteredOrders {
    final auth = context.read<AuthProvider>();
    final myOrders = SampleOrders.retailerOrders
        .where((o) => o.storeName == auth.storeName).toList();
        
    switch (_tab) {
      case 1: return myOrders
          .where((o) => o.status == OrderStatus.pending).toList();
      case 2: return myOrders
          .where((o) => o.status == OrderStatus.accepted).toList();
      case 3: return myOrders
          .where((o) => o.status == OrderStatus.delivered).toList();
      default: return myOrders;
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageProvider>();
    final auth = context.watch<AuthProvider>();
    
    final myOrders = SampleOrders.retailerOrders
        .where((o) => o.storeName == auth.storeName).toList();
    final pendingCount = myOrders.where((o) => o.status == OrderStatus.pending).length;
    final acceptedCount = myOrders.where((o) => o.status == OrderStatus.accepted).length;
    final doneCount = myOrders.where((o) => o.status == OrderStatus.delivered).length;

    final tabs = [
      '${lang.t('all')} (${myOrders.length})', 
      '${lang.t('pending_tab')} ($pendingCount)', 
      '${lang.t('accepted_tab')} ($acceptedCount)', 
      '${lang.t('done_tab')} ($doneCount)'
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.pop(context),
              child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 28)),
            const SizedBox(width: 6),
            Text(lang.t('orders'), style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
            const Spacer(),
            GestureDetector(
              onTap: () async {
                setState(() {}); // Simulate refresh
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Orders Refreshed', style: TextStyle(color: AppColors.snackText)), backgroundColor: AppColors.snackBg, behavior: SnackBarBehavior.floating, duration: const Duration(seconds: 1)));
              },
              child: Icon(LucideIcons.refreshCw, size: 16, color: AppColors.grey),
            ),
          ]),
        ),
        // Tabs
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
          child: Row(children: List.generate(tabs.length, (i) => GestureDetector(
            onTap: () => setState(() => _tab = i),
            child: Container(
              padding: const EdgeInsets.only(bottom: 8, right: 16),
              decoration: BoxDecoration(border: Border(bottom: BorderSide(
                color: i == _tab ? AppColors.green : Colors.transparent, width: 2))),
              child: Text(tabs[i], style: AppTheme.bodySM.copyWith(
                color: i == _tab ? AppColors.green : AppColors.greyDim,
                fontWeight: i == _tab ? FontWeight.w600 : FontWeight.w400)),
            ),
          ))),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              await Future.delayed(const Duration(seconds: 1));
              setState(() {});
            },
            color: AppColors.green,
            child: ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: _filteredOrders.length,
              itemBuilder: (_, i) => _OrderCard(
                order: _filteredOrders[i], 
                lang: lang,
                onUpdate: (newStatus) {
                  setState(() {
                    final idx = SampleOrders.retailerOrders.indexWhere((o) => o.id == _filteredOrders[i].id);
                    if (idx != -1) {
                      SampleOrders.retailerOrders[idx] = SampleOrders.retailerOrders[idx].copyWith(status: newStatus);
                    }
                  });
                },
              ),
            ),
          ),
        ),
        BottomNavBar(currentIndex: 1, isRetailer: true, onTap: (i) {
          if (i == 0) Navigator.pushReplacementNamed(context, '/retailer_home');
          if (i == 2) Navigator.pushNamed(context, '/add_product');
          if (i == 3) Navigator.pushNamed(context, '/transaction_history');
          if (i == 4) Navigator.pushNamed(context, '/profile');
        }),
      ])),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Order order;
  final LanguageProvider lang;
  final Function(OrderStatus) onUpdate;
  const _OrderCard({required this.order, required this.lang, required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    final isPending = order.status == OrderStatus.pending;
    final isAccepted = order.status == OrderStatus.accepted;

    final statusColor = switch (order.status) {
      OrderStatus.pending => AppColors.amber,
      OrderStatus.accepted => AppColors.teal,
      OrderStatus.delivered => AppColors.green,
      OrderStatus.rejected => AppColors.red,
      _ => AppColors.grey,
    };
    final statusLabel = switch (order.status) {
      OrderStatus.pending => '● ${lang.t('pending_tab')}',
      OrderStatus.accepted => '● ${lang.t('accepted_tab')}',
      OrderStatus.delivered => '● ${lang.t('done_tab')}',
      OrderStatus.rejected => '● Rejected',
      _ => '● ${order.status.name}',
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(order.id, style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600))),
          StatusBadge(label: statusLabel, color: statusColor),
        ]),
        const SizedBox(height: 8),
        Text('${order.items} · ₹${order.total.toInt()}', style: AppTheme.bodyXS),
        const SizedBox(height: 6),
        Row(children: [
          const Icon(LucideIcons.user, size: 12), const SizedBox(width: 4),
          Expanded(child: Text('${order.customerName} · ${order.deliveryType} · ${order.time}', style: AppTheme.bodyXS.copyWith(color: AppColors.greyDim))),
        ]),
        if (isPending) ...[
          const SizedBox(height: 10),
          Row(children: [
            Expanded(child: GestureDetector(
              onTap: () {
                onUpdate(OrderStatus.rejected);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order Rejected', style: TextStyle(color: AppColors.snackText)), backgroundColor: AppColors.snackBg, behavior: SnackBarBehavior.floating));
              },
              child: Container(
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.redAlpha(0.3)), color: AppColors.redAlpha(0.08)),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(LucideIcons.x, size: 14, color: AppColors.red), const SizedBox(width: 6),
                Text(lang.t('reject'), textAlign: TextAlign.center, style: AppTheme.bodyXS.copyWith(color: AppColors.red)),
              ])))),
            const SizedBox(width: 8),
            Expanded(child: GestureDetector(
              onTap: () {
                onUpdate(OrderStatus.accepted);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order Accepted', style: TextStyle(color: AppColors.snackText)), backgroundColor: AppColors.snackBg, behavior: SnackBarBehavior.floating));
              },
              child: Container(
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppColors.green),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(LucideIcons.check, size: 14, color: Colors.black), const SizedBox(width: 6),
                Text(lang.t('accept'), textAlign: TextAlign.center, style: AppTheme.bodyXS.copyWith(color: Colors.black, fontWeight: FontWeight.w600)),
              ])))),
          ]),
        ],
        if (isAccepted) ...[
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              onUpdate(OrderStatus.delivered);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order marked as Delivered', style: TextStyle(color: AppColors.snackText)), backgroundColor: AppColors.snackBg, behavior: SnackBarBehavior.floating));
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppColors.teal),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(LucideIcons.truck, size: 14, color: Colors.black), const SizedBox(width: 6),
                Text('Mark as Delivered', textAlign: TextAlign.center, style: AppTheme.bodyXS.copyWith(color: Colors.black, fontWeight: FontWeight.w600)),
              ])),
          ),
        ],
      ]),
    );
  }
}
