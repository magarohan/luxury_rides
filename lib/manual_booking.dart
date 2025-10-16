import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:luxury_rides/fare.dart';

class ManualBookingPage
    extends
        StatefulWidget {
  const ManualBookingPage({
    super.key,
  });

  @override
  State<
    ManualBookingPage
  >
  createState() =>
      _ManualBookingPageState();
}

class _ManualBookingPageState
    extends
        State<
          ManualBookingPage
        > {
  TextEditingController
  fromController =
      TextEditingController();
  TextEditingController
  toController =
      TextEditingController();

  @override
  void
  initState() {
    super.initState();
    fromController.addListener(
      () => setState(
        () {},
      ),
    );
    toController.addListener(
      () => setState(
        () {},
      ),
    );
  }

  @override
  void
  dispose() {
    fromController.dispose();
    toController.dispose();
    super.dispose();
  }

  Widget
  inputField(
    String
    hint,
    String
    iconPath,
    TextEditingController
    controller,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
      ),
      child: Container(
        height: 57.h,
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(
              0xFFD3A242,
            ),
          ),
          borderRadius: BorderRadius.circular(
            8.r,
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: 12.w,
        ),
        child: Row(
          children: [
            Image.asset(
              iconPath,
              height: 24.h,
              width: 24.w,
            ),
            SizedBox(
              width: 8.w,
            ),
            Expanded(
              child: TextField(
                controller: controller,
                style: const TextStyle(
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: TextStyle(
                    color: const Color(
                      0xFFB3B3B3,
                    ),
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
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
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/map.png',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 449.h,
              width: double.infinity,
              color: const Color(
                0xFF000000,
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(
                    'Enter your route',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'inter',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: 18.h,
                  ),
                  inputField(
                    'From',
                    'assets/icons/from.png',
                    fromController,
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
                  inputField(
                    'To',
                    'assets/icons/to.png',
                    toController,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/icons/location.png',
                              height: 24.h,
                              width: 24.w,
                            ),
                            SizedBox(
                              width: 8.w,
                            ),
                            Text(
                              'Choose on Map',
                              style: TextStyle(
                                color: const Color(
                                  0xFFD3A242,
                                ),
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 16.h,
                      ),
                      if (fromController.text.isNotEmpty &&
                          toController.text.isNotEmpty)
                        Container(
                          width: 408.w,
                          height: 52.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              4.r,
                            ),
                            gradient: const LinearGradient(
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
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (
                                        context,
                                      ) => FarePage(
                                        from: fromController.text,
                                        to: toController.text,
                                      ),
                                ),
                              );
                            },
                            child: Text(
                              'Next',
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'inter',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
