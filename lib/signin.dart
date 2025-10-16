import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:luxury_rides/home.dart';

class SigninPage
    extends
        StatefulWidget {
  const SigninPage({
    super.key,
  });

  @override
  State<
    SigninPage
  >
  createState() =>
      _SigninPageState();
}

class _SigninPageState
    extends
        State<
          SigninPage
        > {
  Widget
  inputField(
    String
    hint,
  ) {
    return SizedBox(
      width: 408.w,
      height: 56.h,
      child: TextField(
        style: TextStyle(
          color: Color(
            0xFFFFFFFF,
          ),
          fontFamily: 'inter',
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Color(
              0xFFB3B3B3,
            ),
            fontFamily: 'inter',
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              width: 0.3,
              color: Color(
                0xFFD3A242,
              ),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Color(
                0xFFD3A242,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget
  build(
    BuildContext
    context,
  ) {
    return Scaffold(
      backgroundColor: Color(
        0xFF000000,
      ),
      appBar: AppBar(
        backgroundColor: Color(
          0xFF000000,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(
              context,
            );
          },
          icon: Icon(
            Icons.arrow_back,
            color: Color(
              0xFFF5F5F5,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(
            16.0,
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Welcome Back',
                  style: TextStyle(
                    color:
                        Color(
                          0xFFFFFFFF,
                        ).withValues(
                          alpha: 0.8,
                        ),
                    fontFamily: 'InriaSerif',
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              SizedBox(
                height: 22.h,
              ),
              inputField(
                'Email or Phone Number',
              ),
              SizedBox(
                height: 12.h,
              ),
              inputField(
                'Enter your Password',
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Color(
                        0xFFF5F5F5,
                      ),
                      fontFamily: 'inter',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Container(
                width: 408.w,
                height: 52.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    4.r,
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
                            ) => HomePage(),
                      ),
                    );
                  },
                  child: Text(
                    'Login',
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
              SizedBox(
                height: 24.h,
              ),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      thickness: 0.3,
                      color: Color(
                        0xFFD3A242,
                      ),
                    ),
                  ),
                  Text(
                    'or',
                    style: TextStyle(
                      color: Color(
                        0xFFFFFFFF,
                      ),
                      fontFamily: 'inter',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      thickness: 0.3,
                      color: Color(
                        0xFFD3A242,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 24.h,
              ),
              Container(
                width: 408.w,
                height: 48.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    8.r,
                  ),
                  border: Border.all(
                    width: 0.3,
                    color: Color(
                      0xFFD3A242,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/icons/Gmail.png',
                    ),
                    SizedBox(
                      width: 8.w,
                    ),
                    Text(
                      'Sign up with Gmail',
                      style: TextStyle(
                        color: Color(
                          0xFFF5F5F5,
                        ),
                        fontFamily: 'inter',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 24.h,
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Dont have an account?',
                      style: TextStyle(
                        color: Color(
                          0xFFF5F5F5,
                        ),
                        fontFamily: 'inter',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                      text: ' Sign Up',
                      style: TextStyle(
                        color: Color(
                          0xFFD8A948,
                        ),
                        fontFamily: 'inter',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () {},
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
