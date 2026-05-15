import 'dart:io';

void main() {
  final files = [
    'lib/screens/customer/cart_screen.dart',
    'lib/screens/customer/product_detail_screen.dart',
    'lib/screens/customer/search_results_screen.dart',
    'lib/screens/empty_state_screen.dart',
    'lib/screens/error_state_screen.dart',
    'lib/screens/profile_screen.dart',
    'lib/screens/retailer/add_product_screen.dart',
    'lib/screens/retailer/manage_orders_screen.dart',
    'lib/screens/role_select_screen.dart',
    'lib/theme/app_theme.dart',
    'lib/widgets/bottom_nav_bar.dart'
  ];

  for (final path in files) {
    final file = File(path);
    if (!file.existsSync()) continue;
    var content = file.readAsStringSync();
    
    final lines = content.split('\n');
    for (int i = 0; i < lines.length; i++) {
      if (lines[i].contains('AppColors.') && lines[i].contains('const ')) {
        lines[i] = lines[i].replaceAll('const IconThemeData(', 'IconThemeData(')
                           .replaceAll('const DividerThemeData(', 'DividerThemeData(')
                           .replaceAll('const BorderSide(', 'BorderSide(')
                           .replaceAll('const BoxDecoration(', 'BoxDecoration(')
                           .replaceAll('const Text(', 'Text(')
                           .replaceAll('const Icon(', 'Icon(')
                           .replaceAll('const InputDecoration(', 'InputDecoration(')
                           .replaceAll('const ColorScheme.dark(', 'ColorScheme.dark(');
      }
    }
    file.writeAsStringSync(lines.join('\n'));
  }
}
