import '../../../../core/constants/app_assets.dart';
import '../domain/onboarding_model.dart';

const List<OnboardingModel> onboardingPages = [
  OnboardingModel(
    image: AppAssets.introWelcome,
    title: 'Welcome To Islami',
    description: 'Welcome To Islami App',
  ),
  OnboardingModel(
    image: AppAssets.introMosque,
    title: 'Welcome To Islami',
    description: 'We Are Very Excited To Have You In Our Community',
  ),
  OnboardingModel(
    image: AppAssets.introQuran,
    title: 'Reading the Quran',
    description: 'Read, and your Lord is the Most Generous',
  ),
  OnboardingModel(
    image: AppAssets.introSebha,
    title: 'Sebha',
    description: 'Praise the name of your Lord, the Most High',
  ),
  OnboardingModel(
    image: AppAssets.introRadio,
    title: 'Holy Quran Radio',
    description:
        'You can listen to the Holy Quran Radio through the application for free and easily',
  ),
];
