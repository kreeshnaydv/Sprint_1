import 'package:material_ui/material_ui.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  IconData _icon(String name) => switch (name) {
    'sprout' => Icons.grass,
    'land' => Icons.landscape_outlined,
    'weather' => Icons.wb_sunny_outlined,
    _ => Icons.trending_up,
  };

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(18), children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(colors: [AppTheme.green, AppTheme.darkGreen]),
        ),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Namaste, Farmer! 🌱', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
          SizedBox(height: 7),
          Text('Here is an overview of your farm today.', style: TextStyle(color: Colors.white70)),
        ]),
      ),
      const SizedBox(height: 22),
      const Text('Farm overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      GridView.builder(
        shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        itemCount: DummyData.stats.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.35),
        itemBuilder: (_, i) {
          final item = DummyData.stats[i];
          return Card(child: Padding(padding: const EdgeInsets.all(14), child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(_icon(item['icon']!), color: AppTheme.green, size: 25),
              const SizedBox(height: 7),
              Text(item['value']!, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
              Text(item['title']!, style: const TextStyle(fontSize: 12, color: Colors.black54)),
              Text(item['unit']!, style: const TextStyle(fontSize: 10, color: AppTheme.green)),
            ],
          )));
        },
      ),
      const SizedBox(height: 22),
      const Text('Recent activities', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      ...DummyData.activities.map((item) => Card(
        child: ListTile(
          leading: CircleAvatar(backgroundColor: AppTheme.lightGreen,
            child: Icon(item['status'] == 'Done' ? Icons.check : Icons.event_note, color: AppTheme.green)),
          title: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(item['subtitle']!),
          trailing: Text(item['status']!, style: const TextStyle(fontSize: 11, color: AppTheme.green)),
        ),
      )),
      const SizedBox(height: 12),
      const Text('Sample dashboard figures only. Connect real APIs for live data.',
        style: TextStyle(fontSize: 11, color: Colors.black45)),
    ]);
  }
}
