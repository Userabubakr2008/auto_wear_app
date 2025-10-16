import 'package:auto_wear_app/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class OnboardingButtons extends StatelessWidget {
  final int page;
  final VoidCallback nextPage;
  final VoidCallback goToHome;

  const OnboardingButtons({
    super.key,
    required this.page,
    required this.nextPage,
    required this.goToHome,
  });

  @override
  Widget build(BuildContext context) {
    if (page < 2) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: goToHome,
              child: Text("Skip", style: TextStyle(color: AppColors.white)),
            ),
            GestureDetector(
              onTap: nextPage,
              child: Text("Next", style: TextStyle(color: AppColors.white)),
            ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: GestureDetector(
          onTap: goToHome,
          child: Container(
            padding: EdgeInsets.all(15.0),
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.green,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                "Get Started",
                style: TextStyle(color: AppColors.white),
              ),
            ),
          ),
        ),
      );
    }
  }
}
