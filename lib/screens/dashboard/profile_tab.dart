import 'package:material_ui/material_ui.dart';
import '../../theme/app_theme.dart';
import '../login_screen.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const SizedBox(height: 12),
    const CircleAvatar(radius: 42, backgroundColor: AppTheme.lightGreen,
      child: Icon(Icons.person, size: 48, color: AppTheme.green)),
    const SizedBox(height: 12),
    const Text('Demo Farmer', textAlign: TextAlign.center,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    const Text('farmer@example.com', textAlign: TextAlign.center,
      style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 24),
    const Card(child: Column(children: [
      ListTile(leading: Icon(Icons.person_outline), title: Text('Personal information'), trailing: Icon(Icons.chevron_right)),
      Divider(height: 1),
      ListTile(leading: Icon(Icons.location_on_outlined), title: Text('Farm location'), subtitle: Text('Nepal · Demo profile')),
      Divider(height: 1),
      ListTile(leading: Icon(Icons.help_outline), title: Text('Help and support'), trailing: Icon(Icons.chevron_right)),
    ])),
    const SizedBox(height: 16),
    OutlinedButton.icon(
      onPressed: () => Navigator.pushAndRemoveUntil(context,
        MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false),
      icon: const Icon(Icons.logout), label: const Text('Back to login'),
    ),
  ]);
}
