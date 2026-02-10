import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final List<String> screens = [
    'assets/images/screen1.png',
    'assets/images/screen2.png',
    'assets/images/screen3.png',
  ];
  final List<String> title = [
    'Find Events That Inspire You',
    'Effortless Event Planning',
    'Connect with Friends & Share Moments',
  ];
  late int currentIndex = 0;
  final List<String> subtitle = [
    'Dive into a world of events crafted to fit your unique interests. Whether youare into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.',
    'Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we’ve got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.',
    'Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.',
  ];

  void previousPage() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
    }
  }

  void skipToLast() {
    setState(() {
      currentIndex = screens.length - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Image.asset('assets/images/header.png', width: 150),
        leading: (currentIndex == 1 || currentIndex == 2)
            ? Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(
                  onPressed: previousPage,

                  icon: Icon(Icons.arrow_back_ios, color: Color(0xff0E3A99)),
                ),
              )
            : null,
        actions: [
          if (currentIndex == 0 || currentIndex == 1)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: skipToLast,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffffffff),
                  minimumSize: Size(63, 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8),
                  ),
                ),
                child: Text(
                  'Skip',
                  style: TextStyle(
                    color: Color(0xff0E3A99),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              GestureDetector(
                onHorizontalDragEnd: (details) {
                  if (details.primaryVelocity! < 0 &&
                      currentIndex < screens.length - 1) {
                    setState(() {
                      currentIndex++;
                    });
                  } else if (details.primaryVelocity! > 0 && currentIndex > 0) {
                    setState(() {
                      currentIndex--;
                    });
                  }
                },
                child: Expanded(
                  child: Image.asset(
                    screens[currentIndex],
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(screens.length, (index) {
                    return AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      width: currentIndex == index ? 12 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: currentIndex == index
                            ? Color(0xff0E3A99)
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    );
                  }),
                ),
              ),
              Text(
                title[currentIndex],
                style: TextStyle(
                  color: Color(0xff1C1C1C),
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 10),
              Text(
                subtitle[currentIndex],
                style: TextStyle(
                  color: Color(0xff686868),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 65),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (currentIndex < screens.length - 1) {
                      currentIndex++;
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff0E3A99),
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  currentIndex == screens.length - 1 ? 'Get Started' : 'Next',
                  style: TextStyle(
                    color: Color(0xffFFFFFF),
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
