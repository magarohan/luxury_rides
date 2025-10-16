import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfilePage
    extends
        StatefulWidget {
  const EditProfilePage({
    super.key,
  });

  @override
  State<
    EditProfilePage
  >
  createState() =>
      _EditProfilePageState();
}

class _EditProfilePageState
    extends
        State<
          EditProfilePage
        > {
  String
  gender =
      "Male";

  @override
  Widget
  build(
    BuildContext
    context,
  ) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(
            context,
          ),
        ),
        centerTitle: true,
        title: const Text(
          "Edit Profile",
          style: TextStyle(
            fontFamily: "inter",
            color: Color(
              0xFFF5F5F5,
            ),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 20.h,
          ),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(
                      "https://i.pinimg.com/736x/84/8f/3b/848f3b92a3e2a6040faccad5888f851e.jpg",
                    ),
                  ),
                  CircleAvatar(
                    radius: 17.5,
                    backgroundColor: Colors.white,
                    child: const Icon(
                      Icons.camera_alt,
                      color: Colors.black,
                      size: 18,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Full Name',
                  style: TextStyle(
                    color: Color(
                      0xFFFFFFFF,
                    ),
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              inputField(
                "Alex Turner",
              ),
              SizedBox(
                height: 8.h,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Phone Number',
                  style: TextStyle(
                    color: Color(
                      0xFFFFFFFF,
                    ),
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              Row(
                children: [
                  Container(
                    width: 100.w,
                    height: 55.h,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(
                          0xFFD3A242,
                        ),
                        width: 0.3,
                      ),
                      borderRadius: BorderRadius.circular(
                        8,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          "+971",
                          style: TextStyle(
                            color: Color(
                              0xCCFFFFFF,
                            ),
                            fontFamily: "inter",
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Icon(
                          Icons.arrow_drop_down,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  // Phone number
                  Expanded(
                    child: inputField(
                      "4 123 4567",
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 8.h,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Email',
                  style: TextStyle(
                    color: Color(
                      0xFFFFFFFF,
                    ),
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              inputField(
                "alex.turner@example.com",
              ),
              SizedBox(
                height: 8.h,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Gender',
                  style: TextStyle(
                    color: Color(
                      0xFFFFFFFF,
                    ),
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              Row(
                children: [
                  _genderOption(
                    "Male",
                  ),
                  _genderOption(
                    "Female",
                  ),
                  _genderOption(
                    "Other",
                  ),
                ],
              ),
              SizedBox(
                height: 8.h,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Date of birth',
                  style: TextStyle(
                    color: Color(
                      0xFFFFFFFF,
                    ),
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              dateField(
                "14/08/1995",
              ),
              SizedBox(
                height: 8.h,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Bio',
                  style: TextStyle(
                    color: Color(
                      0xFFFFFFFF,
                    ),
                    fontFamily: 'inter',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              inputField(
                "Hi! I am this....",
              ),
              SizedBox(
                height: 24.h,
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
                  onPressed: () {},
                  child: Text(
                    'Save',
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

  Widget
  inputField(
    String
    hint,
  ) {
    return SizedBox(
      width: 408.w,
      height: 55.h,
      child: TextField(
        style: const TextStyle(
          color: Color(
            0xFFFFFFFF,
          ),
          fontSize: 12,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(
              0xCCFFFFFF,
            ),
            fontFamily: "inter",
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(
                0xFFD3A242,
              ),
              width: 0.3,
            ),
            borderRadius: BorderRadius.circular(
              8,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(
                0xFFD3A242,
              ),
              width: 0.3,
            ),
            borderRadius: BorderRadius.circular(
              4,
            ),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 16.h,
          ),
        ),
      ),
    );
  }

  Widget
  dateField(
    String
    hint,
  ) {
    return SizedBox(
      width: 408.w,
      height: 55.h,
      child: TextField(
        readOnly: true,
        style: const TextStyle(
          color: Color(
            0xFFFFFFFF,
          ),
          fontSize: 16,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(
              0xCCFFFFFF,
            ),
            fontFamily: "inter",
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          suffixIcon: Image.asset(
            'assets/icons/calendar.png',
            color: Color(
              0xFFFFFFFF,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(
                0xFFD3A242,
              ),
              width: 0.3,
            ),
            borderRadius: BorderRadius.circular(
              4,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: Color(
                0xFFD3A242,
              ),
              width: 0.3,
            ),
            borderRadius: BorderRadius.circular(
              4,
            ),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 16.h,
          ),
        ),
      ),
    );
  }

  Widget
  _genderOption(
    String
    value,
  ) {
    return Row(
      children: [
        Radio<
          String
        >(
          value: value,
          groupValue: gender,
          activeColor: Color(
            0xFFD3A242,
          ),
          onChanged:
              (
                val,
              ) {
                setState(
                  () {
                    gender = val!;
                  },
                );
              },
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(
              0xFFFFFFFF,
            ),
            fontFamily: 'inter',
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        SizedBox(
          width: 10.w,
        ),
      ],
    );
  }
}
