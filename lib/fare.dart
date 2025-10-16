import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:luxury_rides/end_ride.dart';

class FarePage
    extends
        StatefulWidget {
  final String
  from;
  final String
  to;

  const FarePage({
    super.key,
    required this.from,
    required this.to,
  });

  @override
  State<
    FarePage
  >
  createState() =>
      _FarePageState();
}

class _FarePageState
    extends
        State<
          FarePage
        > {
  late TextEditingController
  fromController;
  late TextEditingController
  toController;
  TextEditingController
  fareController =
      TextEditingController();

  @override
  void
  initState() {
    super.initState();
    fromController = TextEditingController(
      text: widget.from,
    );
    toController = TextEditingController(
      text: widget.to,
    );
  }

  @override
  void
  dispose() {
    fromController.dispose();
    toController.dispose();
    fareController.dispose();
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
        vertical: 8.h,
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
      backgroundColor: const Color(
        0xFF000000,
      ),
      appBar: AppBar(
        backgroundColor: const Color(
          0xFF000000,
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(
            context,
          ),
        ),
        title: Center(
          child: Text(
            'Offer your fare',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 20.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'AED',
                    style: TextStyle(
                      color: const Color(
                        0xFFD3A242,
                      ),
                      fontFamily: 'inter',
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    width: 8.w,
                  ),
                  Expanded(
                    child: TextFormField(
                      controller: fareController,
                      keyboardType: TextInputType.number,
                      style: TextStyle(
                        color: const Color(
                          0xFFD3A242,
                        ),
                        fontFamily: 'inter',
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: InputDecoration(
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            width: 0.3.w,
                            color: const Color(
                              0xFFD3A242,
                            ),
                          ),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            width: 0.5.w,
                            color: const Color(
                              0xFFD3A242,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 12.h,
              ),
              Text(
                'Recommended fare: AED 200',
                style: TextStyle(
                  color: const Color(
                    0xFFB3B3B3,
                  ),
                  fontFamily: 'inter',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(
                height: 16.h,
              ),
              inputField(
                'From',
                'assets/icons/from.png',
                fromController,
              ),
              inputField(
                'To',
                'assets/icons/to.png',
                toController,
              ),
              SizedBox(
                height: 24.h,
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
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (
                              context,
                            ) => EndRidePage(
                              from: fromController.text,
                              to: toController.text,
                            ),
                      ),
                    );
                  },
                  child: Text(
                    'Request Ride',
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
        ),
      ),
    );
  }
}
