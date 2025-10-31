import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:luxury_rides/documents.dart';
import 'package:luxury_rides/edit_profile.dart';
import 'package:luxury_rides/help.dart';
import 'package:luxury_rides/notifications.dart';
import 'package:luxury_rides/payments.dart';
import 'package:luxury_rides/privacy_policy.dart';
import 'package:luxury_rides/review.dart';
import 'package:luxury_rides/ride_history.dart';
import 'package:luxury_rides/settings.dart';

class ProfileScreen
    extends
        StatefulWidget {
  const ProfileScreen({
    super.key,
  });

  @override
  State<
    ProfileScreen
  >
  createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends
        State<
          ProfileScreen
        > {
  @override
  Widget
  build(
    BuildContext
    context,
  ) {
    return Scaffold(
      backgroundColor: const Color(
        0xFF000000,
      ),
      body: SafeArea(
        child: Column(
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
                        width: 10.w,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "John Doe",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontFamily: 'inter',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Hi! I am this..',
                            style: TextStyle(
                              color: const Color(
                                0xFFB3B3B3,
                              ),
                              fontFamily: 'inter',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (
                                        context,
                                      ) => const EditProfilePage(),
                                ),
                              );
                            },
                            child: Text(
                              'Edit Profile',
                              style: TextStyle(
                                color: const Color(
                                  0xFFB3B3B3,
                                ),
                                fontFamily: 'inter',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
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
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
              ),
              child: Column(
                children: [
                  _menuItem(
                    'assets/icons/document.png',
                    'Documents',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (
                                context,
                              ) => const DocumentsPage(),
                        ),
                      );
                    },
                    Colors.white,
                  ),
                  _menuItem(
                    'assets/icons/review.png',
                    'Review',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (
                                context,
                              ) => const ReviewPage(),
                        ),
                      );
                    },
                    Colors.white,
                  ),
                  _menuItem(
                    'assets/icons/notification.png',
                    'Notifications',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (
                                context,
                              ) => const NotificationsPage(),
                        ),
                      );
                    },
                    Colors.white,
                  ),
                  _menuItem(
                    'assets/icons/payment.png',
                    'Payment Statements',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (
                                context,
                              ) => const PaymentStatementsPage(),
                        ),
                      );
                    },
                    Colors.white,
                  ),
                  _menuItem(
                    'assets/icons/ride.png',
                    'Ride History',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (
                                context,
                              ) => const RideHistoryPage(),
                        ),
                      );
                    },
                    Colors.white,
                  ),
                  _menuItem(
                    'assets/icons/settings.png',
                    'Settings',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (
                                context,
                              ) => const SettingsPage(),
                        ),
                      );
                    },
                    Colors.white,
                  ),
                  _menuItem(
                    'assets/icons/privacy.png',
                    'Privacy Policy',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (
                                context,
                              ) => const PrivacyPolicyPage(),
                        ),
                      );
                    },
                    Colors.white,
                  ),
                  _menuItem(
                    'assets/icons/help.png',
                    'Help',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (
                                context,
                              ) => const HelpPage(),
                        ),
                      );
                    },
                    Colors.white,
                  ),
                  _menuItem(
                    'assets/icons/emergency.png',
                    'Emergency Contacts',
                    () {},
                    Colors.white,
                  ),
                  _menuItem(
                    'assets/icons/logout.png',
                    'Logout',
                    () {},
                    Colors.red,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget
  _menuItem(
    String
    icon,
    String
    title,
    VoidCallback
    onTap,
    Color
    itemColor,
  ) {
    return ListTile(
      leading: Image.asset(
        icon,
        height: 24.h,
        width: 24.w,
        color:
            itemColor ==
                Colors.red
            ? Colors.red
            : Colors.white,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: itemColor,
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
          fontFamily: 'inter',
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Color(
          0xFFD3A242,
        ),
        size: 16,
      ),
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
    );
  }
}
