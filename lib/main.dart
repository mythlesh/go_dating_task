import 'package:flutter/material.dart';
// import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_dating_task/UI/splash_screen.dart';
import 'package:go_dating_task/utils/base_colors.dart';
import 'package:go_dating_task/utils/base_components/base_main_builder.dart';
import 'package:scaled_app/scaled_app.dart';

void main() async {
  runAppScaled(
    const MyApp(),
    scaleFactor: (deviceSize) {
      // screen width used in your UI design
      const double widthOfDesign = 375;
      return deviceSize.width / widthOfDesign;
    },
  );
}

// Developed by Mithilesh Sharma.
class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      initGetStorage();
    });
    super.initState();
  }

  initGetStorage() async {
    await GetStorage.init('MyStorage');
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if ((FocusManager.instance.primaryFocus?.hasFocus ?? false)) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: GetMaterialApp(
        title: 'Matcha Dates',
        debugShowCheckedModeBanner: false,
        locale: const Locale('en', 'US'),
        fallbackLocale: const Locale('en', 'US'),
        builder: (BuildContext context, Widget? child) {
          return MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.0)),
            child: BaseMainBuilder(context: context, child: child),
          );
        },
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: BaseColors.primaryColor),
          bottomSheetTheme: const BottomSheetThemeData(
            backgroundColor: Colors
                .transparent, //   --> optional if you want to change the background color
            surfaceTintColor: Colors.transparent,
          ),
          primaryColorLight: BaseColors.primaryColor,
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.transparent,
          fontFamily: 'SFProDisplay',
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
              TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
            },
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
