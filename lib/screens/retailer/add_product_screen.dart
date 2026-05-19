import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/toggle_row.dart';
import '../../models/product.dart';
import '../../providers/product_provider.dart';
import '../../providers/auth_provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});
  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  bool _delivery = true;
  bool _pickup = true;
  String _selectedEmoji = '🥬';

  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();
  final _descController = TextEditingController();
  
  String _selectedCategory = 'Vegetables';
  String _selectedUnit = 'kg';

  final List<String> _categories = ['Vegetables', 'Fruits', 'Grains', 'Dairy', 'Pulses', 'Herbs'];
  final List<String> _units = ['kg', 'dozen', 'litre', 'piece', '250g', '500g', 'bunch'];

  final Map<String, List<String>> _categoryEmojis = {
    'Vegetables': ['🥬', '🍅', '🧅', '🥔', '🌶️', '🥦', '🧄', '🥕', '🥒', '🌽', '🎋', '🫛', '🍆', '🎃', '🍄', '🥜', '🫚', '🫑', '🥗'],
    'Fruits': ['🥭', '🍌', '🍏', '🍎', '🍉', '🫐', '🥥', '🍇', '🍈', '🍋', '🍓', '🍒', '🍑', '🍍', '🥝', '🍊', '🍐', '🥑'],
    'Grains': ['🌾', '🫘', '🍞', '🥨', '🥐', '🥯'],
    'Dairy': ['🥛', '🧀', '🧈', '🍦', '🥛', '🍼'],
    'Pulses': ['🫘', '🍚', '🍜', '🥣'],
    'Herbs': ['🌿', '🍃', '🌱', '🌵', '☘️', '🎋'],
  };

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final emojis = _categoryEmojis[_selectedCategory] ?? _categoryEmojis['Vegetables']!;
    
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.pop(context),
              child: Icon(LucideIcons.chevronLeft, color: AppColors.grey, size: 28)),
            const SizedBox(width: 6),
            Text('Add Product', style: AppTheme.bodyLG.copyWith(fontWeight: FontWeight.w600)),
          ]),
        ),
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Emoji Selection instead of image
            Text('SELECT ICON', style: AppTheme.label),
            const SizedBox(height: 10),
            Container(
              height: 140,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 6,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                      ),
                      itemCount: emojis.length,
                      itemBuilder: (context, i) {
                        final e = emojis[i];
                        final isSelected = _selectedEmoji == e;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedEmoji = e),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.greenAlpha(0.2) : AppColors.cardHi,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isSelected ? AppColors.green : AppColors.border,
                                width: isSelected ? 1.5 : 1,
                              ),
                            ),
                            child: Center(child: Text(e, style: const TextStyle(fontSize: 20))),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text('PRODUCT NAME', style: AppTheme.label), const SizedBox(height: 8),
            _buildTextField(LucideIcons.shoppingCart, 'e.g. Fresh Tomatoes', _nameController),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('CATEGORY', style: AppTheme.label), const SizedBox(height: 8),
                _dropdown(LucideIcons.folder, _selectedCategory, _categories, (v) {
                  setState(() {
                    _selectedCategory = v!;
                    _selectedEmoji = _categoryEmojis[_selectedCategory]![0];
                  });
                }),
              ])),
              const SizedBox(width: 8),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('UNIT', style: AppTheme.label), const SizedBox(height: 8),
                _dropdown(LucideIcons.scale, _selectedUnit, _units, (v) => setState(() => _selectedUnit = v!)),
              ])),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('PRICE (₹)', style: AppTheme.label), const SizedBox(height: 8),
                _buildTextField(LucideIcons.indianRupee, '40.00', _priceController, isNumber: true, isGreen: true),
              ])),
              const SizedBox(width: 8),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('STOCK (kg)', style: AppTheme.label), const SizedBox(height: 8),
                _buildTextField(LucideIcons.package, '50', _stockController, isNumber: true),
              ])),
            ]),
            const SizedBox(height: 10),
            Text('DESCRIPTION', style: AppTheme.label), const SizedBox(height: 8),
            _buildTextField(null, 'Description...', _descController, maxLines: 3),
            const SizedBox(height: 10),
            Text('SELLING OPTIONS', style: AppTheme.label), const SizedBox(height: 8),
            ToggleRow(iconData: LucideIcons.truck, label: 'Online Delivery', isOn: _delivery, onChanged: (v) => setState(() => _delivery = v)),
            ToggleRow(iconData: LucideIcons.store, label: 'In-Store Pickup', isOn: _pickup, onChanged: (v) => setState(() => _pickup = v)),
            const SizedBox(height: 12),
            PrimaryButton(icon: LucideIcons.check, label: 'Add Product', fontSize: 12,
              onTap: () {
                if (_nameController.text.isEmpty) return;
                
                final auth = context.read<AuthProvider>();
                final product = Product(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: _nameController.text,
                  price: double.tryParse(_priceController.text) ?? 0,
                  unit: _selectedUnit,
                  emoji: _selectedEmoji,
                  storeName: auth.storeName,
                  distance: 0.0,
                  category: _selectedCategory,
                  description: _descController.text,
                );
                
                context.read<ProductProvider>().addProduct(product);
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${_nameController.text} added to catalog!', style: TextStyle(color: AppColors.snackText)), backgroundColor: AppColors.snackBg, behavior: SnackBarBehavior.floating),
                );
                Navigator.pop(context);
              }),
            const SizedBox(height: 24),
          ]),
        )),
      ])),
    );
  }

  Widget _buildTextField(IconData? iconData, String hint, TextEditingController controller, {bool isNumber = false, bool isGreen = false, int maxLines = 1}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(color: AppColors.cardHi, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
      child: Row(crossAxisAlignment: maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center, children: [
        if (iconData != null) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 13),
            child: Icon(iconData, size: 16, color: isGreen ? AppColors.green : AppColors.grey),
          ),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: TextField(
            controller: controller,
            keyboardType: isNumber ? TextInputType.number : TextInputType.text,
            maxLines: maxLines,
            style: AppTheme.bodyMD.copyWith(color: AppColors.white),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: AppTheme.bodyMD.copyWith(color: AppColors.grey),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 13),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _dropdown(IconData iconData, String value, List<String> items, ValueChanged<String?> onChanged) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14),
    decoration: BoxDecoration(color: AppColors.cardHi, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
    child: Row(children: [
      Icon(iconData, size: 16, color: AppColors.grey), const SizedBox(width: 10),
      Expanded(
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            dropdownColor: AppColors.cardHi,
            style: AppTheme.bodyMD.copyWith(color: AppColors.white),
            icon: Icon(LucideIcons.chevronDown, size: 16, color: AppColors.grey),
            items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    ]));
}

