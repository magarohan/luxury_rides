import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PerformancePage
    extends
        StatefulWidget {
  const PerformancePage({
    super.key,
  });

  @override
  State<
    PerformancePage
  >
  createState() =>
      _PerformancePageState();
}

class _PerformancePageState
    extends
        State<
          PerformancePage
        > {
  @override
  Widget
  build(
    BuildContext
    context,
  ) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: 16.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Opacity(
                    opacity: 0.08,
                    child: Image.asset(
                      'assets/images/background2.jpg',
                      width: double.infinity,
                      height: 120.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 15.h,
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 35.r,
                          backgroundImage: const NetworkImage(
                            'https://i.pinimg.com/736x/a1/18/2f/a1182f1dcb1e9afda517026981fa826e.jpg',
                          ),
                        ),
                        SizedBox(
                          width: 12.w,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Basic",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.sp,
                                    fontFamily: 'inter',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(
                                  width: 6.w,
                                ),
                                Image.asset(
                                  'assets/icons/basic.png',
                                  height: 20.h,
                                  width: 20.w,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 4.h,
                            ),
                            SizedBox(
                              width:
                                  MediaQuery.of(
                                    context,
                                  ).size.width *
                                  0.7,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Your tier this week',
                                    style: TextStyle(
                                      color: const Color(
                                        0xFFB3B3B3,
                                      ),
                                      fontFamily: 'inter',
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star,
                                        color: const Color(
                                          0xFFD3A242,
                                        ),
                                        size: 18.sp,
                                      ),
                                      SizedBox(
                                        width: 4.w,
                                      ),
                                      Text(
                                        '4.8',
                                        style: TextStyle(
                                          color: const Color(
                                            0xFFB3B3B3,
                                          ),
                                          fontFamily: 'inter',
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '45 rides to Platinum',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'inter',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Image.asset(
                      'assets/icons/tier.png',
                    ),
                    Text(
                      'Keep 4.65+ rating',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'inter',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(
                      height: 13.h,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Trip completed',
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'inter',
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                          ),
                        ),
                        Text(
                          '50 trips over a week',
                          style: TextStyle(
                            color: const Color(
                              0xFFD3A242,
                            ),
                            fontFamily: 'inter',
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(
                          height: 8.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 180.w,
                              height: 60.h,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 0.3,
                                  color: const Color(
                                    0xFFD3A242,
                                  ),
                                ),
                                borderRadius: BorderRadius.circular(
                                  8.r,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Completed rate',
                                    style: TextStyle(
                                      color: const Color(
                                        0xFFE0E0E0,
                                      ),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  Text(
                                    '80%',
                                    style: TextStyle(
                                      color: const Color(
                                        0xFFF5F5F5,
                                      ),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Container(
                              width: 180.w,
                              height: 60.h,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 0.3,
                                  color: const Color(
                                    0xFFFF3B30,
                                  ),
                                ),
                                borderRadius: BorderRadius.circular(
                                  8.r,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Cancellation rate',
                                    style: TextStyle(
                                      color: const Color(
                                        0xFFE0E0E0,
                                      ),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                  Text(
                                    '20%',
                                    style: TextStyle(
                                      color: const Color(
                                        0xFFF5F5F5,
                                      ),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Today's income",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 14.sp,
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: const Color(
                            0xFFD3A242,
                          ),
                          size: 16.sp,
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'AED 500',
                        style: TextStyle(
                          color: const Color(
                            0xFFD3A242,
                          ),
                          fontWeight: FontWeight.w600,
                          fontSize: 18.sp,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Container(
                      width: double.infinity,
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
                        onPressed: () {},
                        child: Text(
                          '+ Add daily goal',
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'inter',
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 16.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'assets/icons/gift.png',
                            ),
                            SizedBox(
                              width: 6.w,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "\$0",
                                  style: TextStyle(
                                    color: const Color(
                                      0xFFD3A242,
                                    ),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                  ),
                                ),
                                Text(
                                  "Bonus",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: const Color(
                            0xFFD3A242,
                          ),
                          size: 16.sp,
                        ),
                      ],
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
