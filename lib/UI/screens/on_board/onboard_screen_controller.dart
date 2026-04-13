import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:neho_app/infrastructure/commons/constants/image_constants.dart';

class OnboardingController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final currentPage = 0.obs;
  Rx<PageController> pageController = PageController().obs;
  late AnimationController animationController;

  final List<OnboardingData> pages = [
    OnboardingData(
      title: 'Cosmic Match Compatibility',
      description: 'Understand how your cosmic energies align with potential matches.',
      imagePath: ImageConstants.onboardFirst,
      primaryColor: const Color(0xFF2D2D3A),
      accentColor: const Color(0xFFE91E63),
    ),
    OnboardingData(
      title: 'Verified & Authentic Accounts',
      description: 'Connect confidently with profiles that are fully verified and genuinely real.',
      imagePath: ImageConstants.onboardSecond,
      primaryColor: const Color(0xFF0D47A1),
      accentColor: const Color(0xFF64B5F6),
    ),
    OnboardingData(
      title: 'Cosmic Compatibility Compare',
      description: 'Compare astrological traits to see how well you connect with someone.',
      imagePath: ImageConstants.onboardThird,
      primaryColor: const Color(0xFFFF6B35),
      accentColor: const Color(0xFFFFA726),
    ),
  ];
  Timer? timer;
  @override
  void onInit() {
    super.onInit();
    timer = Timer.periodic(Duration(seconds: 5), (Timer timer) {
      if (currentPage < 2) {
        // currentPage.value++;
        pageController.value.animateToPage(currentPage.value+1,duration: Duration(milliseconds: 350),curve: Curves.easeIn,);
      } else {
        currentPage.value = 0;
        pageController.value.animateToPage(0,duration: Duration(milliseconds: 350),curve: Curves.easeIn,);
      }

    });
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  void onPageChanged(int index) {
    currentPage.value = index;
    update();
  }

  void nextPage() {
    if (currentPage.value < pages.length - 1) {
      pageController.value.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void skipToEnd() {
    pageController.value.animateToPage(
      pages.length - 1,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  void onClose() {
    pageController.value.dispose();
    animationController.dispose();
    super.onClose();
  }
}

class OnboardingData {
  final String title;
  final String description;
  final String imagePath;
  final Color primaryColor;
  final Color accentColor;

  OnboardingData({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.primaryColor,
    required this.accentColor,
  });
}