import 'package:ecommerce_app/core/utils/app_colors.dart';
import 'package:ecommerce_app/features/auth/view/screens/sign_up_screen.dart';
import 'package:material_ui/material_ui.dart';

class AuthSelectionScreen extends StatelessWidget {
  const AuthSelectionScreen({super.key});
  static const String routeName = "AuthSelectionScreen";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 100),
            Image.asset("assets/images/onbaording3.png", fit: BoxFit.cover),
            const SizedBox(height: 24),
            Text(
              "Hello!",
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 137),
            MaterialButton(
              minWidth: double.infinity,
              onPressed: () {
                Navigator.pushNamed(context, SignUpScreen.routeName);
              },
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              color: AppColors.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "Sign Up",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: .bold,
                  color: Color(0xffFFFFFF),
                ),
              ),
            ),
            const SizedBox(height: 16),
            MaterialButton(
              minWidth: double.infinity,
              onPressed: () {
                Navigator.pushNamed(context, SignUpScreen.routeName);
              },
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(color: AppColors.primaryColor, width: 1.5),
              ),
              child: Text(
                "login",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: .bold,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
