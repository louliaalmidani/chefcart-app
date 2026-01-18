import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:untitled10/features/Auth/presentation/pages/complete_information/complete_information_view.dart';
import 'package:untitled10/features/Home%20page/presentation/screens/home_page_screen.dart';
import 'package:untitled10/features/splash/presentation/splash_view.dart';
import 'package:untitled10/testtttttttttt.dart';
import 'package:firebase_core/firebase_core.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
  );
  print("firebaseee run succsefullyyyyyyyyyyyy");
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home:
      // HomePage(),
      SplashView(),
    );
  }
}

///////////////////////////////////////////////////////////////////////////////////////
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:untitled10/features/splash/presentation/splash_view.dart'; // Import this
//
//
// void main() async {
//   // 1. Ensure Flutter bindings are initialized
//   WidgetsFlutterBinding.ensureInitialized();
//
//   // 2. Initialize Firebase
//   // Note: If you used the manual JSON method (steps above), you just need this:
//   await Firebase.initializeApp();
//   print("firebaseee run succsefullyyyyyyyyyyyy");
//   // 3. Run the App
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Market App',
//       theme: ThemeData(
//         // Using your colors
//         primaryColor: const Color(0xFFffff99),
//         scaffoldBackgroundColor: const Color(0xFFffff99),
//         useMaterial3: true,
//       ),
//       // Start with your Splash Screen or Auth Screen
//       home: SplashView(),
//     );
//   }
// }
