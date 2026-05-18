import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../utils/snackbar_util.dart';
import '../../widgets/primary_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class _AddressData {
  String name;
  String line1;
  String line2;
  String type;

  _AddressData({
    required this.name,
    required this.line1,
    required this.line2,
    this.type = 'Home',
  });
}

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key});

  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  final List<_AddressData> _addresses = [
    _AddressData(
      name: 'Priya Sharma',
      line1: '42 Kothrud Society',
      line2: 'Pune – 411038',
      type: 'Home',
    ),
    _AddressData(
      name: 'Priya Sharma',
      line1: 'Baner Road Office, 3rd Floor',
      line2: 'Pune – 411045',
      type: 'Work',
    ),
  ];

  void _showAddressSheet({_AddressData? existing, int? index}) {
    final nameCtrl  = TextEditingController(text: existing?.name  ?? '');
    final line1Ctrl = TextEditingController(text: existing?.line1 ?? '');
    final line2Ctrl = TextEditingController(text: existing?.line2 ?? '');
    String type = existing?.type ?? 'Home';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cardHi,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.only(
            left: 20, right: 20, top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 36, height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                existing == null ? 'ADD NEW ADDRESS' : 'EDIT ADDRESS',
                style: AppTheme.label,
              ),
              const SizedBox(height: 16),

              // Type chips
              Row(
                children: ['Home', 'Work', 'Other'].map((t) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setSheetState(() => type = t),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: type == t ? AppColors.greenAlpha(0.12) : AppColors.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: type == t ? AppColors.green : AppColors.border,
                        ),
                      ),
                      child: Text(t,
                        style: AppTheme.bodySM.copyWith(
                          color: type == t ? AppColors.green : AppColors.grey,
                          fontWeight: type == t ? FontWeight.w600 : FontWeight.w400,
                        )),
                    ),
                  ),
                )).toList(),
              ),
              const SizedBox(height: 14),

              _inputField(nameCtrl,  'Full Name',       LucideIcons.user),
              const SizedBox(height: 10),
              _inputField(line1Ctrl, 'Address Line 1',  LucideIcons.mapPin),
              const SizedBox(height: 10),
              _inputField(line2Ctrl, 'City, PIN Code',  LucideIcons.building2),
              const SizedBox(height: 20),

              PrimaryButton(
                label: existing == null ? 'Save Address' : 'Update Address',
                icon: LucideIcons.check,
                fontSize: 12,
                onTap: () {
                  if (nameCtrl.text.trim().isEmpty || line1Ctrl.text.trim().isEmpty) {
                    CustomSnackBar.show(ctx,
                      'Please fill in all required fields', isError: true);
                    return;
                  }
                  Navigator.pop(ctx);
                  setState(() {
                    final addr = _AddressData(
                      name:  nameCtrl.text.trim(),
                      line1: line1Ctrl.text.trim(),
                      line2: line2Ctrl.text.trim(),
                      type:  type,
                    );
                    if (index != null) {
                      _addresses[index] = addr;
                    } else {
                      _addresses.add(addr);
                    }
                  });
                  CustomSnackBar.show(context,
                    existing == null ? 'Address saved ✓' : 'Address updated ✓');
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField(TextEditingController ctrl, String hint, IconData icon) =>
      Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            const SizedBox(width: 12),
            Icon(icon, size: 16, color: AppColors.grey),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: ctrl,
                style: AppTheme.bodyMD,
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: AppTheme.bodyMD.copyWith(color: AppColors.greyDim),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 12),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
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
                    child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 28),
                  ),
                  const SizedBox(width: 6),
                  Text('Saved Addresses',
                    style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => _showAddressSheet(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.greenAlpha(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.greenAlpha(0.4)),
                      ),
                      child: Row(
                        children: [
                          Icon(LucideIcons.plus, size: 12, color: AppColors.green),
                          const SizedBox(width: 4),
                          Text('Add New',
                            style: AppTheme.tiny.copyWith(
                              color: AppColors.green, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: _addresses.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(LucideIcons.mapPin, size: 48, color: AppColors.greyDim),
                          const SizedBox(height: 16),
                          Text('No saved addresses', style: AppTheme.headingXS),
                          const SizedBox(height: 6),
                          Text(
                            'Add your delivery addresses here',
                            style: AppTheme.bodySM.copyWith(color: AppColors.greyDim),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: 160,
                            child: PrimaryButton(
                              label: 'Add Address',
                              icon: LucideIcons.plus,
                              fontSize: 12,
                              onTap: () => _showAddressSheet(),
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      itemCount: _addresses.length,
                      itemBuilder: (context, i) {
                        final addr = _addresses[i];
                        final typeColor = addr.type == 'Home'
                            ? AppColors.green
                            : addr.type == 'Work'
                                ? AppColors.teal
                                : AppColors.amber;
                        final typeIcon  = addr.type == 'Home'
                            ? LucideIcons.house
                            : addr.type == 'Work'
                                ? LucideIcons.briefcase
                                : LucideIcons.mapPin;

                        return Dismissible(
                          key: Key('addr-$i-${addr.line1}'),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.only(right: 20),
                            decoration: BoxDecoration(
                              color: AppColors.red.withAlpha(30),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.red.withAlpha(60)),
                            ),
                            alignment: Alignment.centerRight,
                            child: const Icon(LucideIcons.trash2, color: AppColors.red),
                          ),
                          onDismissed: (_) {
                            setState(() => _addresses.removeAt(i));
                            CustomSnackBar.show(context, 'Address removed');
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 38, height: 38,
                                  decoration: BoxDecoration(
                                    color: typeColor.withAlpha(25),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Icon(typeIcon, size: 16, color: typeColor),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 7, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: typeColor.withAlpha(20),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Text(addr.type,
                                              style: AppTheme.tiny.copyWith(
                                                color: typeColor, fontSize: 9,
                                                fontWeight: FontWeight.w600)),
                                          ),
                                          const Spacer(),
                                          GestureDetector(
                                            onTap: () => _showAddressSheet(
                                              existing: addr, index: i),
                                            child: Container(
                                              padding: const EdgeInsets.all(4),
                                              child: Icon(LucideIcons.pencil,
                                                size: 14, color: AppColors.grey),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(addr.name,
                                        style: AppTheme.bodyMD.copyWith(
                                          fontWeight: FontWeight.w600)),
                                      const SizedBox(height: 2),
                                      Text(addr.line1, style: AppTheme.bodySM),
                                      Text(addr.line2, style: AppTheme.bodyXS),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
