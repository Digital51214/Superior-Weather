import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:superior_weather/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'model/weather_api_services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  try {
    if (FirebaseAuth.instance.currentUser == null) {
      await FirebaseAuth.instance.signInAnonymously();
    }
  } catch (e) {
    print("Auth Error: $e");
  }

  await WeatherApiService.loadKeysFromFirestore();
  MediaKit.ensureInitialized();
  runApp(const MyApp());
}
//
// void main() async { // async add kiya
//   WidgetsFlutterBinding.ensureInitialized();
//
//   // Firebase ko initialize karna yahan zaroori hai
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//
//
//   runApp(const MyApp());
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Superior Weather',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:superior_weather/video_splash.dart';
//
//
// final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'Superior Weather',
//       debugShowCheckedModeBanner: false,
//
//       // optional (you can keep it)
//       navigatorObservers: [routeObserver],
//
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//
//       // 👇 GetX initial route system
//       initialRoute: '/splash',
//
//       getPages: [
//         GetPage(
//           name: '/splash',
//           page: () => VideoSplashScreen(),
//         ),
//
//         // future screens example:
//         // GetPage(name: '/home', page: () => HomeScreen()),
//       ],
//     );
//   }
// }