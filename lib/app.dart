import 'package:ghumgham/pages/splash_screen.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: Colors.white70,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white70,
        fontFamily: 'Jersey15',
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
