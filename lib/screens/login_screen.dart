import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'sign_up_page.dart';
import 'dashboard/dashboard_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void openDashboard() => Navigator.pushReplacement(
    context, MaterialPageRoute(builder: (_) => const DashboardPage()));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 35, 24, 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Icon(Icons.agriculture, size: 68, color: AppTheme.green),
            const SizedBox(height: 18),
            const Text('Welcome back', textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.darkGreen)),
            const SizedBox(height: 8),
            const Text('Sign in to continue to Paddy Nepal', textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 34),
            TextField(controller: email, keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email address', prefixIcon: Icon(Icons.email_outlined))),
            const SizedBox(height: 16),
            TextField(controller: password, obscureText: true,
              decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline))),
            Align(alignment: Alignment.centerRight,
              child: TextButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Password reset is not connected in this demo.'))),
                child: const Text('Forgot password?'))),
            const SizedBox(height: 12),
            SizedBox(height: 52, child: FilledButton(onPressed: openDashboard, child: const Text('Sign in'))),
            const SizedBox(height: 18),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Text("Don't have an account? "),
              TextButton(onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SignUpPage())), child: const Text('Create account')),
            ]),
            const SizedBox(height: 12),
            const Text('Demo screen: authentication is not connected to a backend.',
              textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.black45)),
          ]),
        ),
      ),
    );
  }
}
