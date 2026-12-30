import 'package:material_ui/material_ui.dart';
import '../../data/dummy_data.dart';
import '../../theme/app_theme.dart';

class CropsTab extends StatelessWidget {
  const CropsTab({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text('Your crop records', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 5),
      const Text('Example crop information for the Sprint 2 demo.', style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 14),
      ...DummyData.crops.map((crop) => Card(
        child: Padding(padding: const EdgeInsets.all(16), child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const CircleAvatar(backgroundColor: AppTheme.lightGreen,
                child: Icon(Icons.grass, color: AppTheme.green)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(crop['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('${crop['stage']} · ${crop['area']}', style: const TextStyle(color: Colors.black54, fontSize: 12)),
              ])),
              Text('${((crop['progress'] as double) * 100).round()}%',
                style: const TextStyle(color: AppTheme.green, fontWeight: FontWeight.bold)),
            ]),
            const SizedBox(height: 14),
            LinearProgressIndicator(value: crop['progress'] as double,
              minHeight: 7, borderRadius: BorderRadius.circular(10)),
          ],
        )),
      )),
    ],
  );
}
