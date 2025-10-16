import 'package:auto_wear_app/modules/home/view/home_view.dart';
import 'package:auto_wear_app/modules/onboarding/widgets/onboarding_buttons.dart';
import 'package:auto_wear_app/modules/onboarding/widgets/onboarding_page.dart';
import 'package:auto_wear_app/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> pages = [
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZKoLq3Xo1OWl39jzmTNTOEoUX0d1v7Fe2UQ&s",
      "title": "Welcome,discover Phones",
      "subtitle": "Explore amazing Phones",
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRrtjko9s93MbjDSECYQN6Bmy9JlP2Vxd6QLA&s",
      "title": "Find Your Style",
      "subtitle": "Choose the best clothes for you",
    },
  ];

  void nextPage() {
    if (_currentPage < pages.length - 1) {
      _controller.nextPage(
        duration: Duration(milliseconds: 400),
        curve: Curves.ease,
      );
    } else {
      goToHome();
    }
  }

  void goToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  return OnboardingPage(
                    imageUrl: pages[index]["image"]!,
                    title: pages[index]["title"]!,
                    subtitle: pages[index]["subtitle"]!,
                    buttonText: _currentPage == pages.length - 1
                        ? "Get Started"
                        : "Next",
                  );
                },
              ),
            ),
            OnboardingButtons(
              page: _currentPage,
              nextPage: nextPage,
              goToHome: goToHome,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
