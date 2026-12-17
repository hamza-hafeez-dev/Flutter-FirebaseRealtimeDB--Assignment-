import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: Container(
          height: 600.h,
          width: 220.w,
          decoration: BoxDecoration(
            color: Colors.white60,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Text(
                'Welcome To ELMs',
                style: TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: .bold,
                ),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                height: 45.h,
                width: 120.w,
                child: TextField(
                  style: TextStyle(fontSize: 14, color: Colors.white),
                  decoration: InputDecoration(
                    isDense: true,
                    labelStyle: TextStyle(color: Colors.black54),
                    labelText: 'Enter Email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20.h),
              SizedBox(
                height: 45.h,
                width: 120.w,
                child: TextField(
                  style: TextStyle(fontSize: 14, color: Colors.white),
                  decoration: InputDecoration(
                    isDense: true,
                    labelStyle: TextStyle(color: Colors.black54),
                    labelText: 'Enter Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.r),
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
