import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:luxury_rides/home.dart';

class EndRidePage
    extends
        StatefulWidget {
  final String
  from;
  final String
  to;

  const EndRidePage({
    super.key,
    required this.from,
    required this.to,
  });

  @override
  State<
    EndRidePage
  >
  createState() =>
      _EndRidePageState();
}

class _EndRidePageState
    extends
        State<
          EndRidePage
        > {
  late final String
  fromLocation;
  late final String
  toLocation;

  @override
  void
  initState() {
    super.initState();
    fromLocation =
        widget.from;
    toLocation =
        widget.to;
  }

  Widget
  locationField(
    String
    label,
    String
    location,
    String
    iconPath,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 8.h,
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: const Color(
                      0xFFB3B3B3,
                    ),
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  location,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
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
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(
            context,
          ),
        ),
        title: Text(
          'Towards ${toLocation.isNotEmpty ? toLocation : "Destination"}',
          style: const TextStyle(
            color: Colors.white,
            fontFamily: 'inter',
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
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
            child: Align(
              alignment: Alignment.bottomCenter,
              child: FractionallySizedBox(
                heightFactor: 0.5,
                widthFactor: 1.0,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(
                        20,
                      ),
                    ),
                  ),
                  padding: const EdgeInsets.all(
                    16,
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 55.h,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(
                            Radius.circular(
                              8,
                            ),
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
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.directions_car,
                              color: Colors.white,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    'Ride',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: 'inter',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        '2 Km, 15 Min',
                                        style: TextStyle(
                                          color: Color(
                                            0xFFB3B3B3,
                                          ),
                                          fontFamily: 'inter',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 4,
                                      ),
                                      Icon(
                                        Icons.arrow_upward,
                                        color: Colors.green,
                                      ),
                                      SizedBox(
                                        width: 4,
                                      ),
                                      Text(
                                        '5%',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontFamily: 'inter',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            const Text(
                              'AED 250',
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'inter',
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(
                              8,
                            ),
                            topRight: Radius.circular(
                              8,
                            ),
                          ),
                          border: BorderDirectional(
                            top: BorderSide(
                              width: 0.3,
                              color: Color(
                                0xFFD3A242,
                              ),
                            ),
                          ),
                        ),
                        child: locationField(
                          'From',
                          fromLocation,
                          'assets/icons/from.png',
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(
                              8,
                            ),
                            bottomRight: Radius.circular(
                              8,
                            ),
                          ),
                          border: BorderDirectional(
                            bottom: BorderSide(
                              width: 0.3,
                              color: Color(
                                0xFFD3A242,
                              ),
                            ),
                          ),
                        ),
                        child: locationField(
                          'To',
                          toLocation,
                          'assets/icons/to.png',
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          decoration: const BoxDecoration(
                            border: BorderDirectional(
                              bottom: BorderSide(
                                width: 0.3,
                                color: Color(
                                  0xFFD3A242,
                                ),
                              ),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                            ),
                            child: Container(
                              width: double.infinity,
                              decoration: const BoxDecoration(
                                border: BorderDirectional(
                                  bottom: BorderSide(
                                    width: 0.3,
                                    color: Color(
                                      0xFFD3A242,
                                    ),
                                  ),
                                ),
                              ),
                              child: TextButton(
                                onPressed: () {
                                  _cancelRideDialog(
                                    context,
                                  );
                                },
                                style: TextButton.styleFrom(
                                  alignment: Alignment.centerLeft,
                                  padding: EdgeInsets.zero,
                                ),
                                child: const Text(
                                  'Cancel Ride',
                                  style: TextStyle(
                                    color: Color(
                                      0xFFFF3B30,
                                    ),
                                    fontFamily: 'inter',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 27.h,
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(
                              0xFFFF3B30,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                8.r,
                              ),
                            ),
                          ),
                          onPressed: () => {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (
                                      context,
                                    ) => const HomePage(),
                              ),
                            ),
                          },
                          child: const Text(
                            'End Ride',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'inter',
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void
  _cancelRideDialog(
    BuildContext
    context,
  ) {
    showDialog(
      context: context,
      builder:
          (
            context,
          ) => Dialog(
            backgroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                12,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(
                16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/images/cancel_ride.png',
                  ),

                  const Text(
                    "Are you sure you want to cancel ride?",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'inter',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Color(
                                0xFFD3A242,
                              ),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                8,
                              ),
                            ),
                          ),
                          onPressed: () => Navigator.pop(
                            context,
                          ),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(
                              color: Color(
                                0xFFF5F5F5,
                              ),
                              fontFamily: 'inter',
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      Expanded(
                        child: Container(
                          width: 174.w,
                          height: 45.h,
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
                                      ) => const HomePage(),
                                ),
                              );
                            },
                            child: Text(
                              'Sure',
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
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }
}
