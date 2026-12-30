import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'dashboard/dashboard_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    name.dispose(); email.dispose(); phone.dispose(); address.dispose(); password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create account')),
      body: SafeArea(child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Icon(Icons.agriculture, size: 62, color: AppTheme.green),
          const SizedBox(height: 12),
          const Text('Join Paddy Nepal', textAlign: TextAlign.center,
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: AppTheme.darkGreen)),
          const SizedBox(height: 25),
          TextField(controller: name, decoration: const InputDecoration(labelText: 'Full name', prefixIcon: Icon(Icons.person_outline))),
          const SizedBox(height: 13),
          TextField(controller: email, keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email address', prefixIcon: Icon(Icons.email_outlined))),
          const SizedBox(height: 13),
          TextField(controller: phone, keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Phone number', prefixIcon: Icon(Icons.phone_outlined))),
          const SizedBox(height: 13),
          TextField(controller: address, decoration: const InputDecoration(labelText: 'Address', prefixIcon: Icon(Icons.location_on_outlined))),
          const SizedBox(height: 13),
          TextField(controller: password, obscureText: true,
            decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline))),
          const SizedBox(height: 22),
          SizedBox(height: 52, child: FilledButton(
            onPressed: () => Navigator.pushAndRemoveUntil(context,
              MaterialPageRoute(builder: (_) => const DashboardPage()), (_) => false),
            child: const Text('Create account'),
          )),
          const SizedBox(height: 10),
          const Text('Demo screen: this form does not save user details or create a real account.',
            textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.black45)),
        ]),
      )),
    );
  }
}
