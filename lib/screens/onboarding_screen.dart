import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final controller = PageController();
  int page = 0;

  final items = const [
    (Icons.agriculture, 'Smarter farming', 'Plan your crops and manage everyday farm activities in one place.'),
    (Icons.cloud_outlined, 'Weather awareness', 'Keep an eye on weather conditions before making field decisions.'),
    (Icons.storefront_outlined, 'Market updates', 'Explore sample crop prices and stay informed about the market.'),
  ];

  void finish() => Navigator.pushReplacement(
    context, MaterialPageRoute(builder: (_) => const LoginScreen()));

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(onPressed: finish, child: const Text('Skip')),
            ),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: items.length,
                onPageChanged: (value) => setState(() => page = value),
                itemBuilder: (_, index) {
                  final item = items[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 190, height: 190,
                          decoration: const BoxDecoration(color: AppTheme.lightGreen, shape: BoxShape.circle),
                          child: Icon(item.$1, size: 95, color: AppTheme.green),
                        ),
                        const SizedBox(height: 38),
                        Text(item.$2, textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold, color: AppTheme.darkGreen)),
                        const SizedBox(height: 14),
                        Text(item.$3, textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.black54)),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(items.length, (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.all(4),
                height: 8, width: page == i ? 25 : 8,
                decoration: BoxDecoration(color: page == i ? AppTheme.green : Colors.black26,
                  borderRadius: BorderRadius.circular(20)),
              )),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(width: double.infinity, height: 52,
                child: FilledButton(
                  onPressed: () {
                    if (page == items.length - 1) {
                      finish();
                    } else {
                      controller.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeInOut);
                    }
                  },
                  child: Text(page == items.length - 1 ? 'Get started' : 'Continue'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
