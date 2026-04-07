 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Const%20/Colors.dart';

Widget buildStatCard(String title, String value, String sub, IconData icon, {bool isAlert = false}) {
    return Container(
      padding:  EdgeInsets.all(20.0.r),
      decoration: BoxDecoration(color: kCardColor, borderRadius: BorderRadius.circular(15)),
      child: Column(
        spacing: 6.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color:  Colors.orange, size: 20.r),
          Text(title, style:  TextStyle(color: kTextColor, fontSize: 14.sp)),
          Text(value, style:  TextStyle(color: Colors.white, fontSize: 22.sp, fontWeight: FontWeight.bold)),
          Text(sub, style: TextStyle(color: isAlert ? Colors.redAccent : Colors.green, fontSize: 12.sp)),
        ],
      ),
    );
  }