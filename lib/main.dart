import 'package:ecommerce_app/features/auth/view/screens/login_screen.dart';
import 'package:ecommerce_app/features/auth/view/screens/sign_up_screen.dart';
import 'package:ecommerce_app/features/onboarding/auth_selection_screen.dart';
import 'package:ecommerce_app/features/onboarding/onboarding_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: OnboardingScreen.routeName,
      routes: {
        OnboardingScreen.routeName: (context) => OnboardingScreen(),
        LogInScreen.routeName: (context) => LogInScreen(),
        AuthSelectionScreen.routeName: (context) => const AuthSelectionScreen(),
        SignUpScreen.routeName: (context) => const SignUpScreen(),
      },
    );
  }
}
