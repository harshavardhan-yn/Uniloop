import 'package:flutter/material.dart';
import  'main_navigation_screen.dart';
// ==========================================
// 4. ONBOARDING SCREEN
// ==========================================
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _slides = [
    {"title": "Buy Essentials Cheap", "desc": "Find textbooks, lab gear, and electronics from your seniors."},
    {"title": "Sell What You Don't Need", "desc": "Turn your old PG appliances and room decor into cash."},
    {"title": "Safe Campus Trading", "desc": "Connect only with verified students from your college."},
  ];

  void _finishOnboarding() {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainNavigation()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(onPressed: _finishOnboarding, child: const Text('Skip')),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount: _slides.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 200,
                          width: 200,
                          decoration: BoxDecoration(color: Colors.teal[50], shape: BoxShape.circle),
                          child: Icon(Icons.shopping_bag_outlined, size: 80, color: Colors.teal[300]),
                        ),
                        const SizedBox(height: 40),
                        Text(_slides[index]["title"]!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                        Text(_slides[index]["desc"]!, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Page Indicators
                  Row(
                    children: List.generate(_slides.length, (index) => Container(
                          margin: const EdgeInsets.only(right: 8),
                          height: 8, width: _currentPage == index ? 24 : 8,
                          decoration: BoxDecoration(color: _currentPage == index ? Colors.teal : Colors.grey[300], borderRadius: BorderRadius.circular(4)),
                        )),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                    onPressed: () {
                      if (_currentPage == _slides.length - 1) {
                        _finishOnboarding();
                      } else {
                        _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
                      }
                    },
                    child: Text(_currentPage == _slides.length - 1 ? 'Get Started' : 'Next'),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}