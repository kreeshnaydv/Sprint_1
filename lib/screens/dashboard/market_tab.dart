import 'package:material_ui/material_ui.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';

class MarketTab extends StatelessWidget {
  const MarketTab({super.key});

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const Text('Sample market prices', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    const SizedBox(height: 6),
    const Text('Illustrative values only; not current market quotations.', style: TextStyle(color: Colors.black54, fontSize: 12)),
    const SizedBox(height: 14),
    ...DummyData.market.map((item) => Card(child: ListTile(
      leading: const CircleAvatar(backgroundColor: AppTheme.lightGreen,
        child: Icon(Icons.grain, color: AppTheme.green)),
      title: Text(item['name']!, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(item['price']!),
      trailing: Text(item['change']!, style: TextStyle(
        color: item['change']!.startsWith('+') ? AppTheme.green : Colors.red,
        fontWeight: FontWeight.bold)),
    ))),
  ]);
}
