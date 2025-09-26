import 'package:flutter/material.dart';
import 'package:islamiapp/app_theme.dart';
import 'homeSceen.dart';

class OnboardingScreen extends StatefulWidget {
  static const String routeName = "/onboarding";

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController _controller = PageController();
  int _currentPage = 0;

  List<String> images = [
    "assets/images/onboard1.png",
    "assets/images/onboard2.png",
    "assets/images/onboard3.png",
    "assets/images/onboard4.png",
    "assets/images/onboard5.png",
  ];

  List<String> titles = [
    "Welcome To Islmi App",
    "Welcome To Islami",
    "Reading the Quran",
    "Bearish",
    "Holy Quran Radio",
  ];

  List<String> descriptions = [
    "",
    "We Are Very Excited To Have You In Our Community",
    "Read, and your Lord is the Most Generous.",
    "Praise the name of your Lord, the Most High.",
    "You can listen to the Holy Quran Radio through the application for free and easily.",
  ];

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // الهيدر
            Container(
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/header.png',
                fit: BoxFit.fitWidth,
                height: MediaQuery.of(context).size.height * 0.15,
              ),
            ),
            // الصفحات
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: images.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(images[index], height: MediaQuery.sizeOf(context).height * 0.5),
                      SizedBox(height: 20),
                      Text(
                        titles[index], // العنوان
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontSize: 24, // حجم العنوان
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16), // مسافة بين العنوان والوصف
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 20),
                        child: Text(
                          descriptions[index], // الوصف
                          style: TextStyle(
                            color: AppTheme.primary,
                            fontSize: 18, // حجم الوصف
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            // أزرار التنقل + النقاط
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // زر Back
                _currentPage > 0
                      ? TextButton(
                          onPressed: () {
                            _controller.previousPage(
                              duration: Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Text(
                            "Back",
                            style: TextStyle(
                              color: AppTheme.primary,
                              fontSize: 18,
                            ),
                          ),
                        )
                      : SizedBox(
                          width: 60,
                        ),
                  // النقاط
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      images.length,
                      (index) => Container(
                        margin: EdgeInsets.all(4),
                        width: _currentPage == index ? 12 : 8,
                        height: _currentPage == index ? 12 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? AppTheme.primary
                              : Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                  // زر Next / Finish
                  TextButton(
                    onPressed: () {
                      if (_currentPage == images.length - 1) {
                        // آخر صفحة -> يفتح الهوم
                        Navigator.pushReplacementNamed(
                            context, homescreen.routeName);
                      } else {
                        _controller.nextPage(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    child: Text(
                      _currentPage == images.length - 1 ? "Finish" : "Next",
                      style: TextStyle(
                        color: AppTheme.primary,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
