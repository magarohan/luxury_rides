import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:luxury_rides/signin.dart';

class OnboardingPage
    extends
        StatelessWidget {
  const OnboardingPage({
    super.key,
  });

  @override
  Widget
  build(
    BuildContext
    context,
  ) {
    return AnimatedOpacity(
      opacity: 1.0,
      duration: const Duration(
        milliseconds: 2000,
      ),
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                'assets/images/background.jpg',
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              SizedBox(
                height: 110.h,
              ),
              Center(
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 74.w,
                  height: 60.h,
                ),
              ),
              SizedBox(
                height: 14.h,
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Welcome to the world of',
                      style: TextStyle(
                        fontFamily: 'InriaSerif',
                        fontWeight: FontWeight.w400,
                        fontSize: 40.sp,
                        color: Color(
                          0xFFFFFFFF,
                        ),
                      ),
                    ),
                    TextSpan(
                      text: ' Luxury ',
                      style: TextStyle(
                        fontFamily: 'InriaSerif',
                        fontWeight: FontWeight.w400,
                        fontSize: 40.sp,
                        color: Color(
                          0xFFD3A242,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Discover a world premium vehicle at your \n fingertips. Unleash the thrill of driving in style.\n Your journey begins here. ',
                  style: TextStyle(
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    color: Color(
                      0xFFFFFFFF,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 422.h,
              ),
              Container(
                width: 408.w,
                height: 52.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    4,
                  ),
                  gradient: LinearGradient(
                    colors: [
                      Color(
                        0xFFD3A242,
                      ),
                      Color(
                        0xFF6D5422,
                      ),
                    ],
                  ),
                ),
                child: TextButton(
                  style: TextButton.styleFrom(),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (
                              context,
                            ) => SigninPage(),
                      ),
                    );
                  },
                  child: Text(
                    'Lets Go',
                    style: TextStyle(
                      color: Color(
                        0xFFFFFFFF,
                      ),
                      fontFamily: 'inter',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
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
