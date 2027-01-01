import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/constants/app_assets.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/pages/login_page.dart';
import 'package:library_system/pages/onboarding_second_page.dart';

class OnboardingFirstPage extends StatelessWidget {
  const OnboardingFirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: Column(
        children: [
          // 1. الجزء العلوي: الصورة المنحنية وفوقها الشريط العلوي (الشعار + زر تخطي)
          Stack(
            children: [
              ClipPath(
                clipper: BottomCurveClipper(),
                child: SizedBox(
                  height: 360,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        AppAssets.onboardingLibrary,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.55),
                              Colors.transparent,
                            ],
                            stops: const [0.0, 0.45],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.horizontalPadding,
                    vertical: AppSizes.size8,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: AppSizes.size35,
                            height: AppSizes.size35,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                AppSizes.size10,
                              ),
                              border: Border.all(
                                color: AppColors.gold,
                                width: AppSizes.size1,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppSizes.size8,
                              ),
                              child: Image.asset(
                                AppAssets.logo,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSizes.size10),
                          Text(
                            LocalsKeys.appName.tr(),
                            style: const TextStyle(
                              fontSize: AppSizes.size18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.black.withOpacity(0.25),
                          side: BorderSide(
                            color: AppColors.gold.withOpacity(0.8),
                            width: AppSizes.size1,
                          ),
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.size16,
                          ),
                          minimumSize: const Size(
                            0,
                            AppSizes.onboardingSkipHeight,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginPage(),
                            ),
                          );
                        },
                        child: Text(
                          LocalsKeys.commonSkip.tr(),
                          style: const TextStyle(
                            fontSize: AppSizes.onboardingSkipFontSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // 2. الجزء السفلي: النصوص المكبرة، المؤشر، وزر ابدأ الآن
          Expanded(
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.horizontalPadding),
                child: Column(
                  children: [
                    const Spacer(),
                    Text(
                      LocalsKeys.onboardingStep1.tr(),
                      style: const TextStyle(
                        color: AppColors.gold,
                        fontSize: 15, // تم التكبير
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSizes.size12),
                    Text(
                      LocalsKeys.onboardingTitle1.tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28, // تم التكبير
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSizes.size14),
                    Text(
                      LocalsKeys.onboardingDesc1.tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16, // تم التكبير
                        height: 1.5, // تباعد مريح بين الأسطر
                        color: colors.onSurface.withOpacity(0.75),
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: AppSizes.size6,
                          width: AppSizes.size22,
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: BorderRadius.circular(AppSizes.size4),
                          ),
                        ),
                        const SizedBox(width: AppSizes.size8),
                        Container(
                          height: AppSizes.size6,
                          width: AppSizes.size6,
                          decoration: BoxDecoration(
                            color: colors.outline,
                            borderRadius: BorderRadius.circular(AppSizes.size4),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.size24),
                    SizedBox(
                      width: double.infinity,
                      height: AppSizes.onboardingLoginButtonHeight,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const OnboardingSecondPage(),
                            ),
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              LocalsKeys.onboardingGetStarted.tr(),
                              style: const TextStyle(
                                fontSize: 17, // تم التكبير
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: AppSizes.size8),
                            const Icon(
                              Icons.arrow_forward,
                              size: AppSizes.size20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// كلاس رسم الانحناء السفلي للصورة
class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 45);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 25,
      size.width,
      size.height - 45,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
