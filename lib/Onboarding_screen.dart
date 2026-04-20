import 'package:flutter/material.dart';
import 'package:superior_weather/BottomNavBarScreen.dart';
import 'package:superior_weather/Widgets/Arcbutton.dart';
import 'package:superior_weather/Widgets/Background.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  int _currentPage = 0;
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  final List<OnboardingData> _pages = [
    OnboardingData(
      imagePath: 'assets/images/page1.png',
      title: 'Real-Time Forecasts',
      description:
      'Accurate current conditions, hourly updates, and extended outlooks powered by trusted national weather data',
    ),
    OnboardingData(
      imagePath: 'assets/images/page2.png',
      title: 'Severe Alerts',
      description:
      'Instant watches and warnings. Get notified when rain is near or lightning is detected close to you',
    ),
    OnboardingData(
      imagePath: 'assets/images/page3.png',
      title: 'Live Radar & Video',
      description:
      'Track storms live, watch 24/7 coverage, and view daily video forecasts inside the app',
    ),
  ];

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );
    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    _fadeController.forward();
    _scaleController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _goToNextPage() {
    if (_currentPage < _pages.length - 1) {
      _fadeController.reverse().then((_) {
        setState(() {
          _currentPage++;
        });
        _scaleController.reset();
        _fadeController.forward();
        _scaleController.forward();
      });
    }
  }

  void _onboardingComplete() {
    // TODO: Replace YourNextScreen with your actual screen
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>Bottomnavbarscreen()),
        (Route<dynamic>route)=>false);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Background(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                flex: 55,
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: ScaleTransition(
                    scale: _scaleAnim,
                    child: Center(
                      child: Image.asset(
                        _pages[_currentPage].imagePath,
                        fit: BoxFit.contain,
                        width: size.width * 0.75,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                height: size.height * 0.415,
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                padding: const EdgeInsets.fromLTRB(24, 10, 24, 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: size.height * 0.02),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pages.length, (index) {
                        final isActive = index == _currentPage;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isActive
                                ? const Color(0xFF5DD9A4)
                                : const Color(0xFFB8EDD5),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 25),
                    FadeTransition(
                      opacity: _fadeAnim,
                      child: Text(
                        _pages[_currentPage].title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1A1A),
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    FadeTransition(
                      opacity: _fadeAnim,
                      child: Text(
                        _pages[_currentPage].description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF6B7280),
                          height: 1.55,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    ArcProgressButton(
                      totalSteps: 3,
                      onStepTap: _goToNextPage,
                      onComplete: _onboardingComplete,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingData {
  final String imagePath;
  final String title;
  final String description;

  const OnboardingData({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}
