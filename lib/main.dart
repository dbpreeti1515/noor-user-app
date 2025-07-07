import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return MaterialApp.router(
      title: "Seer-app",
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColor.primaryColor1,
        colorScheme: const ColorScheme.light(
          primary: AppColor.primaryColor1,
          onPrimary: Colors.white,
        ),
      ),
    );
  }
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.portraitDown,
//     ]);

//     return MaterialApp.router(
//       title: "Seer-app",
//       debugShowCheckedModeBanner: false,
//       routerDelegate: AppRouter.router.routerDelegate,
//       routeInformationProvider: AppRouter.router.routeInformationProvider,
//       theme: ThemeData(
//         scaffoldBackgroundColor: AppColor.primaryColor1,
//         colorScheme: const ColorScheme.light(
//           primary: AppColor.primaryColor1,
//           onPrimary: Colors.white,
//         ),
//       ),

//       routerConfig: AppRouter.router,
//     );
//   }
// }
