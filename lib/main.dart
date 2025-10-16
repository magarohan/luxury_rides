import 'package:flutter/material.dart';
import 'package:luxury_rides/onboarding.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void
main() {
  runApp(
    const MainApp(),
  );
}

class MainApp
    extends
        StatelessWidget {
  const MainApp({
    super.key,
  });

  @override
  Widget
  build(
    BuildContext
    context,
  ) {
    return ScreenUtilInit(
      designSize: const Size(
        440,
        956,
      ),
      minTextAdapt: true,
      builder:
          (
            context,
            child,
          ) {
            return MaterialApp(
              home: OnboardingPage(),
              debugShowCheckedModeBanner: false,
            );
          },
    );
  }
}
