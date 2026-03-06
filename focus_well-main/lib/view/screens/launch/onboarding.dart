import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/screens/auth/login/login.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import '../../widget/my_button_widget.dart';
import '../../widget/my_text_widget.dart';
import '../../widget/common_image_view_widget.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({Key? key}) : super(key: key);

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _onboardingData = [
    OnboardingData(
      image: Assets.imagesOn1,
      title: 'Welcome to Your Wellness Assistant!',
      subtitle:
          'Your day, smartly planned. Focuswell helps you balance your mind, goals, and schedule — all in one place. Let\'s build a better, healthier routine together.',
    ),
    OnboardingData(
      image: Assets.imagesOn2,
      title: 'Personalized Daily Summaries',
      subtitle:
          'Get personalized daily summaries with AI. We combine your calendar, goals, and mood to help you focus on what truly matters.',
    ),
    OnboardingData(
      image: Assets.imagesOn3,
      title: 'Mood & Wellness Tracking',
      subtitle:
          'Track your mood daily and receive insights about your emotional patterns. Your data stays private and helps you grow.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _navigateToNextScreen();
    }
  }

  void _navigateToNextScreen() {
    Get.to(() => Login());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 7,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return CommonImageView(
                    height: Get.height,
                    width: Get.width,
                    radius: 0,
                    imagePath: _onboardingData[index].image,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MyText(
                  paddingLeft: 16,
                  paddingRight: 16,
                  paddingTop: 30,
                  text: _onboardingData[_currentPage].title,
                  size: 20,
                  lineHeight: 1.5,
                  weight: FontWeight.w600,
                  color: kTertiaryColor,
                  textAlign: TextAlign.center,
                  paddingBottom: 12,
                ),
                // Subtitle
                MyText(
                  size: 14,
                  paddingLeft: 16,
                  paddingRight: 16,
                  text: _onboardingData[_currentPage].subtitle,
                  color: kHintColor,
                  lineHeight: 1.5,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Page indicators
        ],
      ),
      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: MyButton(
          buttonText: _currentPage == _onboardingData.length - 1
              ? 'Get Started'
              : 'Next',
          onTap: _nextPage,
          height: 50,
          bgColor: kSecondaryColor,
          textColor: kPrimaryColor,
        ),
      ),
    );
  }
}

class OnboardingData {
  final String image;
  final String title;
  final String subtitle;

  OnboardingData({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}
