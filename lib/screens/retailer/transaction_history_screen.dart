import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/bottom_nav_bar.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class _TxData {
  final String id;
  final String customerName;
  final List<String> items;
  final double amount;
  final String date;
  final String status; // 'completed' | 'pending' | 'refunded'
  final String paymentMode;

  const _TxData({
    required this.id,
    required this.customerName,
    required this.items,
    required this.amount,
    required this.date,
    required this.status,
    required this.paymentMode,
  });
}

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  static const List<_TxData> _transactions = [
    _TxData(
      id: 'TXN-001', customerName: 'Priya Sharma',
      items: ['Fresh Tomatoes (2 kg)', 'Curry Leaves (1 bunch)'],
      amount: 90, date: 'Today · 9:14 AM',
      status: 'completed', paymentMode: 'UPI',
    ),
    _TxData(
      id: 'TXN-002', customerName: 'Anita Kulkarni',
      items: ['Green Chilli (500 g)', 'Coriander (2 bunch)', 'Ginger (250 g)'],
      amount: 75, date: 'Today · 7:32 AM',
      status: 'completed', paymentMode: 'UPI',
    ),
    _TxData(
      id: 'TXN-003', customerName: 'Suresh Patil',
      items: ['Fresh Tomatoes (5 kg)'],
      amount: 200, date: 'Yesterday · 6:45 PM',
      status: 'pending', paymentMode: 'COD',
    ),
    _TxData(
      id: 'TXN-004', customerName: 'Meena Joshi',
      items: ['Basmati Rice (2 kg)', 'Toor Dal (1 kg)'],
      amount: 240, date: 'Yesterday · 2:10 PM',
      status: 'completed', paymentMode: 'UPI',
    ),
    _TxData(
      id: 'TXN-005', customerName: 'Vijay Desai',
      items: ['Sweet Corn (6 pcs)', 'Spinach (500 g)'],
      amount: 195, date: '17 May · 11:00 AM',
      status: 'refunded', paymentMode: 'UPI',
    ),
    _TxData(
      id: 'TXN-006', customerName: 'Kavita More',
      items: ['Red Onions (3 kg)', 'Potatoes (5 kg)'],
      amount: 209, date: '16 May · 3:30 PM',
      status: 'completed', paymentMode: 'Card',
    ),
    _TxData(
      id: 'TXN-007', customerName: 'Deepak Rane',
      items: ['Country Tomatoes (2 kg)'],
      amount: 70, date: '15 May · 8:20 AM',
      status: 'completed', paymentMode: 'UPI',
    ),
    _TxData(
      id: 'TXN-008', customerName: 'Pooja Shetty',
      items: ['Fresh Mint (1 bunch)', 'Garlic (250 g)'],
      amount: 40, date: '14 May · 10:05 AM',
      status: 'completed', paymentMode: 'UPI',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final totalRevenue = _transactions
        .where((t) => t.status == 'completed')
        .fold<double>(0, (s, t) => s + t.amount);
    final pendingCount = _transactions.where((t) => t.status == 'pending').length;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // App bar
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 6),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(LucideIcons.chevronLeft,
                      color: AppColors.grey, size: 28),
                  ),
                  const SizedBox(width: 6),
                  Text('Transaction History',
                    style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
                ],
              ),
            ),

            // Summary strip
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
              child: Row(
                children: [
                  _summaryChip('REVENUE', '₹${totalRevenue.toInt()}', AppColors.green),
                  const SizedBox(width: 8),
                  _summaryChip('PENDING', '$pendingCount order${pendingCount != 1 ? 's' : ''}', AppColors.amber),
                  const SizedBox(width: 8),
                  _summaryChip('TOTAL TXN', '${_transactions.length}', AppColors.teal),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('RECENT TRANSACTIONS', style: AppTheme.label),
              ),
            ),
            const SizedBox(height: 6),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                itemCount: _transactions.length,
                itemBuilder: (_, i) => _TxCard(tx: _transactions[i]),
              ),
            ),

            BottomNavBar(
              currentIndex: 3,
              isRetailer: true,
              onTap: (i) {
                if (i == 0) Navigator.pushReplacementNamed(context, '/retailer_home');
                if (i == 1) Navigator.pushNamed(context, '/manage_orders');
                if (i == 2) Navigator.pushNamed(context, '/add_product');
                if (i == 4) Navigator.pushNamed(context, '/profile');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryChip(String label, String value, Color color) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: color.withAlpha(18),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: color.withAlpha(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
            style: AppTheme.tiny.copyWith(color: color.withAlpha(180), fontSize: 8)),
          const SizedBox(height: 4),
          Text(value,
            style: AppTheme.bodyLG.copyWith(
              color: color, fontWeight: FontWeight.w700, fontSize: 14)),
        ],
      ),
    ),
  );
}

class _TxCard extends StatelessWidget {
  final _TxData tx;
  const _TxCard({required this.tx});

  Color get _statusColor => tx.status == 'completed' ? AppColors.green
      : tx.status == 'pending' ? AppColors.amber : AppColors.red;

  IconData get _statusIcon => tx.status == 'completed' ? LucideIcons.circleCheck
      : tx.status == 'pending' ? LucideIcons.clock : LucideIcons.circleX;

  IconData get _payIcon => tx.paymentMode == 'UPI'
      ? LucideIcons.smartphone
      : tx.paymentMode == 'Card' ? LucideIcons.creditCard : LucideIcons.banknote;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: icon + customer + amount/status
          Row(
            children: [
              Container(
                width: 34, height: 34,
                decoration: BoxDecoration(
                  color: _statusColor.withAlpha(22),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Center(
                  child: Icon(_statusIcon, size: 16, color: _statusColor),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tx.customerName,
                      style: AppTheme.bodyMD.copyWith(fontWeight: FontWeight.w600)),
                    Text(tx.date, style: AppTheme.bodyXS),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('₹${tx.amount.toInt()}',
                    style: AppTheme.bodyLG.copyWith(
                      color: _statusColor, fontWeight: FontWeight.w700)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: _statusColor.withAlpha(20),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(tx.status.toUpperCase(),
                      style: AppTheme.tiny.copyWith(
                        color: _statusColor, fontSize: 8, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Items list
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.cardHi,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: tx.items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Row(
                  children: [
                    Icon(LucideIcons.package, size: 10, color: AppColors.greyDim),
                    const SizedBox(width: 6),
                    Text(item,
                      style: AppTheme.bodyXS.copyWith(color: AppColors.grey)),
                  ],
                ),
              )).toList(),
            ),
          ),
          const SizedBox(height: 6),

          // Footer
          Row(
            children: [
              Icon(LucideIcons.hash, size: 10, color: AppColors.greyDim),
              const SizedBox(width: 3),
              Text(tx.id,
                style: AppTheme.tiny.copyWith(color: AppColors.greyDim)),
              const Spacer(),
              Icon(_payIcon, size: 10, color: AppColors.greyDim),
              const SizedBox(width: 4),
              Text(tx.paymentMode,
                style: AppTheme.tiny.copyWith(color: AppColors.greyDim)),
            ],
          ),
        ],
      ),
    );
  }
}
