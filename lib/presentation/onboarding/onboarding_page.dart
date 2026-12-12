import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../core/constants/colors.dart';
import '../auth/login_page.dart';
import 'onboarding_view_model.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  final OnboardingViewModel _viewModel = OnboardingViewModel();
  int _page = 0;
  final _slides = const [
    (icon: Icons.directions_car_filled_rounded, eyebrow: 'THE JOURNEY STARTS HERE', title: 'Your next ride,\njust a tap away.', body: 'Discover a curated collection of cars for every plan, every road and every occasion.'),
    (icon: Icons.tune_rounded, eyebrow: 'MADE AROUND YOU', title: 'Find the car\nthat fits your life.', body: 'Explore your favourites, compare details and choose the ride that feels right.'),
    (icon: Icons.lock_rounded, eyebrow: 'SIMPLE & SECURE', title: 'Book with ease.\nDrive with confidence.', body: 'A smoother rental experience from browsing to booking, all in one place.'),
  ];

  Future<void> _finish() async {
    await _viewModel.setSeenOnboarding();
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_page];
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(24, 16, 24, 8), child: Row(children: [
          const Text('EURO RENS', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2.5, color: AppColors.black)),
          const Spacer(),
          TextButton(onPressed: _finish, child: const Text('Skip', style: TextStyle(color: Color(0xFF858B96), fontWeight: FontWeight.w600))),
        ])),
        Expanded(child: PageView.builder(
          controller: _controller, itemCount: _slides.length,
          onPageChanged: (i) => setState(() => _page = i),
          itemBuilder: (context, index) {
            final item = _slides[index];
            return Padding(padding: const EdgeInsets.fromLTRB(28, 28, 28, 24), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(width: 250, height: 250, decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(125)),
                child: Stack(alignment: Alignment.center, children: [
                  Container(width: 190, height: 190, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(100))),
                  Icon(item.icon, size: 92, color: AppColors.black),
                  Positioned(bottom: 32, right: 34, child: Container(width: 42, height: 42, decoration: BoxDecoration(color: AppColors.accentBlue, borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.check_rounded, color: Colors.white))),
                ]),
              ),
              const SizedBox(height: 46),
              Text(item.eyebrow, style: const TextStyle(fontSize: 10, letterSpacing: 2.2, fontWeight: FontWeight.w800, color: AppColors.accentBlue)),
              const SizedBox(height: 14),
              Text(item.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 31, height: 1.12, letterSpacing: -1, fontWeight: FontWeight.w900, color: AppColors.black)),
              const SizedBox(height: 16),
              Text(item.body, textAlign: TextAlign.center, style: const TextStyle(fontSize: 15, height: 1.6, color: Color(0xFF858B96))),
            ]));
          },
        )),
        Padding(padding: const EdgeInsets.fromLTRB(24, 8, 24, 28), child: Row(children: [
          SmoothPageIndicator(controller: _controller, count: _slides.length, effect: const ExpandingDotsEffect(activeDotColor: AppColors.black, dotColor: Color(0xFFD8DCE2), dotHeight: 7, dotWidth: 7, expansionFactor: 3)),
          const Spacer(),
          SizedBox(width: 150, height: 52, child: ElevatedButton(
            onPressed: _page == _slides.length - 1 ? _finish : () => _controller.nextPage(duration: const Duration(milliseconds: 350), curve: Curves.easeOut),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.black, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
            child: Text(_page == _slides.length - 1 ? 'Get started' : 'Continue', style: const TextStyle(fontWeight: FontWeight.w700)),
          )),
        ])),
      ])),
    );
  }
}
