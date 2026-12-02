import 'package:ecommerce_app/core/utils/app_colors.dart';
import 'package:ecommerce_app/core/utils/app_images.dart';
import 'package:ecommerce_app/features/onboarding/auth_selection_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const String routeName = "OnboardingScreen";

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final List<OnboardingData> onboardingData = dataOnboarding();

  int index = 0;

  final PageController controller = PageController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              // Onboarding Images
              Expanded(
                flex: 3,
                child: PageView.builder(
                  controller: controller,
                  itemCount: onboardingData.length,
                  onPageChanged: (value) {
                    setState(() {
                      index = value;
                    });
                  },
                  itemBuilder: (context, pageIndex) {
                    return Center(
                      child: Image.asset(
                        onboardingData[pageIndex].imagePath,
                        fit: BoxFit.contain,
                      ),
                    );
                  },
                ),
              ),

              // Page Indicator
              SmoothPageIndicator(
                controller: controller,
                count: onboardingData.length,
                effect: ExpandingDotsEffect(
                  spacing: 10,
                  radius: 150,
                  dotWidth: 5,
                  dotHeight: 5,
                  activeDotColor: AppColors.primaryColor,
                ),
              ),

              const SizedBox(height: 35),

              // Animated Title and Description
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.15),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: Column(
                  key: ValueKey(index),
                  children: [
                    Text(
                      onboardingData[index].title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      onboardingData[index].descrabtion,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(), // Next / Get Started Button
              MaterialButton(
                minWidth: double.infinity,
                onPressed: () {
                  if (index < onboardingData.length - 1) {
                    controller.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    Navigator.of(context)
                        .pushReplacementNamed(AuthSelectionScreen.routeName);
                  }
                },
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                color: AppColors.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  index < onboardingData.length - 1 ? "Next" : "Get Started",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xffFFFFFF),
                  ),
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

// Onboarding Data Model
class OnboardingData {
  final String title;
  final String descrabtion;
  final String imagePath;

  OnboardingData({
    required this.title,
    required this.descrabtion,
    required this.imagePath,
  });
}

// Onboarding Data
List<OnboardingData> dataOnboarding() {
  return [
    OnboardingData(
      title: "Discover Trends",
      descrabtion: "Now we are here to provide variety of the best fashion",
      imagePath: AppImages.onbaording1,
    ),
    OnboardingData(
      title: "Latest out fit",
      descrabtion: "Express your self through the art of the fashionism",
      imagePath: AppImages.onbaording2,
    ),
  ];
}
