
import 'package:material_ui/material_ui.dart';
import 'Pages/splash_screen.dart';

void main() {
  runApp(const PaddyNepalApp());
}

const Color primaryGreen = Color(0xFF2E7D32);

class PaddyNepalApp extends StatelessWidget {
  const PaddyNepalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Paddy Nepal',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryGreen,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFFDF5),
      ),
      home: const SplashScreen(),
    );
  }
}
