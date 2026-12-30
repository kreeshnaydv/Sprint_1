import 'package:material_ui/material_ui.dart';
import '../../theme/app_theme.dart';

class WeatherTab extends StatelessWidget {
  const WeatherTab({super.key});

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Card(child: Padding(padding: const EdgeInsets.all(22), child: Column(children: [
      const Text('Sample weather overview', style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 18),
      const Icon(Icons.wb_cloudy_outlined, size: 76, color: AppTheme.green),
      const Text('28°C', style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold)),
      const Text('Partly cloudy · Example data', style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 20),
      const Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _WeatherMetric(icon: Icons.water_drop_outlined, label: 'Humidity', value: '65%'),
        _WeatherMetric(icon: Icons.air, label: 'Wind', value: '8 km/h'),
        _WeatherMetric(icon: Icons.umbrella_outlined, label: 'Rain', value: '20%'),
      ]),
    ]))),
    const SizedBox(height: 12),
    const Text('Weather figures are dummy values and are not a forecast.',
      style: TextStyle(color: Colors.black45, fontSize: 11)),
  ]);
}

class _WeatherMetric extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _WeatherMetric({required this.icon, required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Column(children: [
    Icon(icon, color: AppTheme.green), const SizedBox(height: 5),
    Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
    Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54)),
  ]);
}
