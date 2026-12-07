import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/Home_screen/home_screen.dart';

const Color kDarkBg = Color(0xFF121212);
const Color kGoldAccent = Color(0xFFE2BE7A);
const Color kMutedText = Color(0xFFB8B0A0);

class IslamiIntroScreen extends StatefulWidget {
  const IslamiIntroScreen({super.key});

  @override
  State<IslamiIntroScreen> createState() => _IslamiIntroScreenState();
}

class _IslamiIntroScreenState extends State<IslamiIntroScreen> {
  final _introKey = GlobalKey<IntroductionScreenState>();

  void _goToHome(BuildContext context) {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => HomeScreen()));
  }

  Widget _buildSlideImage(String path, {double height = 240}) {
    return Image.asset(path, height: height, fit: BoxFit.contain);
  }

  @override
  Widget build(BuildContext context) {
    const pageDecoration = PageDecoration(
      pageColor: kDarkBg,
      imageFlex: 4,
      bodyFlex: 2,
      imagePadding: EdgeInsets.only(top: 90, left: 24, right: 24),
      bodyPadding: EdgeInsets.symmetric(horizontal: 24),
      titleTextStyle: TextStyle(
        color: kGoldAccent,
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
      bodyTextStyle: TextStyle(color: kMutedText, fontSize: 14, height: 1.4),
    );

    final pages = <PageViewModel>[
      PageViewModel(
        title: 'Welcome To Islami App',
        body: 'We Are Very Excited To Have You In Our Community',
        image: _buildSlideImage('assets/intro_screen/1.png'),
        decoration: pageDecoration,
      ),
      PageViewModel(
        title: 'Welcome To Islami',
        body: 'We Are Very Excited To Have You In Our Community',
        image: _buildSlideImage('assets/intro_screen/2.png'),
        decoration: pageDecoration,
      ),
      PageViewModel(
        title: 'Reading the Quran',
        body: 'Read, and your Lord is the Most Generous',
        image: _buildSlideImage('assets/intro_screen/3.png'),
        decoration: pageDecoration,
      ),
      PageViewModel(
        title: 'Bearish',
        body: 'Praise the name of your Lord, the Most High',
        image: _buildSlideImage('assets/intro_screen/4.png'),
        decoration: pageDecoration,
      ),
      PageViewModel(
        title: 'Holy Quran Radio',
        body:
            'You can listen to the Holy Quran Radio through the application for free and easily',
        image: _buildSlideImage('assets/intro_screen/5.png'),
        decoration: pageDecoration,
      ),
    ];

    return IntroductionScreen(
      key: _introKey,
      globalBackgroundColor: kDarkBg,
      pages: pages,
      globalHeader: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Image.asset(
            'assets/intro_screen/top.png',
            height: 70,
            fit: BoxFit.contain,
          ),
        ),
      ),
      showSkipButton: true,
      showBackButton: true,
      skip: const Text(
        'Skip',
        style: TextStyle(color: kGoldAccent, fontWeight: FontWeight.w600),
      ),
      back: const Text(
        'Back',
        style: TextStyle(color: kGoldAccent, fontWeight: FontWeight.w600),
      ),
      next: const Text(
        'Next',
        style: TextStyle(color: kGoldAccent, fontWeight: FontWeight.w600),
      ),
      done: const Text(
        'Finish',
        style: TextStyle(color: kGoldAccent, fontWeight: FontWeight.w700),
      ),
      onSkip: () => _goToHome(context),
      onDone: () => _goToHome(context),
      dotsDecorator: DotsDecorator(
        size: const Size(8, 8),
        activeSize: const Size(20, 8),
        color: Colors.grey.shade700,
        activeColor: kGoldAccent,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
