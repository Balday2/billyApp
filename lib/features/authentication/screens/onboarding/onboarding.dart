import 'package:billy/common/widgets/fullbutton_loading.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:billy/features/authentication/controllers/onboarding_controller.dart';
import 'package:billy/features/authentication/screens/onboarding/widgets/onboarding_dot_navigation.dart';
import 'package:billy/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:billy/features/authentication/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:billy/utils/constants/image_strings.dart';
import 'package:billy/utils/constants/sizes.dart';
import 'package:billy/utils/constants/text_strings.dart';
import 'package:billy/utils/device/device_utils.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(OnBoardingController());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 8,
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.updatePageIndicator,
                children: const [
                  OnboardingPage(
                    image: XImages.onboardingImage1,
                    title: XTexts.onBoardingTitle1,
                    subTitle: XTexts.onBoardingSubTitle1
                  ),
                  OnboardingPage(
                    image: XImages.onboardingImage2,
                    title: XTexts.onBoardingTitle2,
                    subTitle: XTexts.onBoardingSubTitle2
                  ),
                  OnboardingPage(
                    image: XImages.onboardingImage3,
                    title: XTexts.onBoardingTitle3,
                    subTitle: XTexts.onBoardingSubTitle3
                  ),
                ],
              ),
            ),
        
            const Expanded(
              flex: 2,
            //   bottom: XDeviceUtils.getBottomNavigationBarHeight(),
            //   left: 0,
            //   right: 0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    OnboardingDotNavigation(),
                    SizedBox(height: XSizes.spaceBtwItems),
                    OnboardingNextButton(),
                    // SizedBox(height: XSizes.spaceBtwItems),
                    // OnboardingSkip(),
                  ],
                ),
              ),
            )
        
        
            
          ],
        ),
      ),
    );
  }
}

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    return  XFullButtonWithLoading(
      onPressed: () => OnBoardingController.instance.nextPage(),
      title: 'Suivant',
      loading: false,
    );
  }
}


