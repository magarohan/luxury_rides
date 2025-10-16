import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MybookingPage
    extends
        StatefulWidget {
  const MybookingPage({
    super.key,
  });

  @override
  State<
    MybookingPage
  >
  createState() =>
      _MybookingPageState();
}

class _MybookingPageState
    extends
        State<
          MybookingPage
        >
    with
        TickerProviderStateMixin {
  late TabController
  _tabController;

  @override
  void
  initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
    );
    _tabController.addListener(
      () => setState(
        () {},
      ),
    );
  }

  Widget
  _buildTab(
    String
    title,
    String
    iconPath,
    int
    index,
  ) {
    bool
    isSelected =
        _tabController.index ==
        index;
    return Tab(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isSelected) ...[
            Image.asset(
              iconPath,
              height: 18.h,
              width: 18.w,
            ),
            SizedBox(
              width: 6.w,
            ),
          ],
          Text(
            title,
            style: TextStyle(
              fontFamily: 'inter',
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget
  _bookingCard(
    String
    typeIcon,
    String
    name,
    bool
    paid,
    String
    statusIcon, {
    bool
        isCancelled =
        false,
  }) {
    return Container(
      height: 145.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          8,
        ),
        border: Border.all(
          color:
              const Color(
                0xFFFFFFFF,
              ).withValues(
                alpha: 0.14,
              ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(
          10,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Image.asset(
                  'assets/icons/name.png',
                ),
                SizedBox(
                  width: 6.w,
                ),
                Text(
                  name,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Text(
                  'AED 250',
                  style: TextStyle(
                    color: const Color(
                      0xFFB3B3B3,
                    ),
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 4.h,
            ),
            Row(
              children: [
                Image.asset(
                  'assets/icons/calendar.png',
                ),
                SizedBox(
                  width: 6.w,
                ),
                Text(
                  'Aug 23, 2025 . 10:00 AM',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Image.asset(
                  'assets/icons/pin.png',
                ),
                SizedBox(
                  width: 6.w,
                ),
                Text(
                  'Downtown --> Dubai Marina',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Image.asset(
                  typeIcon,
                ),
                SizedBox(
                  width: 6.w,
                ),
                Text(
                  'Bentley',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Image.asset(
                  'assets/icons/phone.png',
                ),
                SizedBox(
                  width: 6.w,
                ),
                Text(
                  '+971 123 456 789',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                if (isCancelled)
                  Image.asset(
                    statusIcon,
                  )
                else if (paid) ...[
                  Image.asset(
                    'assets/icons/paid.png',
                  ),
                  SizedBox(
                    width: 6.w,
                  ),
                  Text(
                    'Paid',
                    style: TextStyle(
                      color: const Color(
                        0xFFB3B3B3,
                      ),
                      fontFamily: 'inter',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ] else
                  Image.asset(
                    'assets/icons/cash.png',
                  ),
              ],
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
    return SafeArea(
      child: Container(
        color: const Color(
          0xFF000000,
        ),
        child: Column(
          children: [
            Material(
              color: const Color(
                0xFF000000,
              ),
              child: TabBar(
                controller: _tabController,
                labelColor: const Color(
                  0xFFD3A242,
                ),
                unselectedLabelColor: Colors.white,
                indicatorColor: const Color(
                  0xFFD3A242,
                ),
                dividerColor: Colors.transparent,
                tabs: [
                  _buildTab(
                    "Upcoming",
                    'assets/icons/car.png',
                    0,
                  ),
                  _buildTab(
                    "Cancelled",
                    'assets/icons/cancelled.png',
                    1,
                  ),
                  _buildTab(
                    "Completed",
                    'assets/icons/paid.png',
                    2,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 12.h,
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Upcoming
                  ListView(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                    ),
                    children: [
                      _bookingCard(
                        'assets/icons/car.png',
                        'John Doe',
                        false,
                        '',
                        isCancelled: false,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      _bookingCard(
                        'assets/icons/car.png',
                        'John Doe',
                        true,
                        '',
                        isCancelled: false,
                      ),
                    ],
                  ),
                  // Cancelled
                  ListView(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                    ),
                    children: [
                      _bookingCard(
                        'assets/icons/car.png',
                        'John Doe',
                        false,
                        'assets/icons/cancelled.png',
                        isCancelled: true,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      _bookingCard(
                        'assets/icons/car.png',
                        'John Doe',
                        false,
                        'assets/icons/cancelled.png',
                        isCancelled: true,
                      ),
                    ],
                  ),
                  // Completed
                  ListView(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                    ),
                    children: [
                      _bookingCard(
                        'assets/icons/car.png',
                        'John Doe',
                        true,
                        'assets/icons/paid.png',
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      _bookingCard(
                        'assets/icons/car.png',
                        'John Doe',
                        true,
                        'assets/icons/paid.png',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
