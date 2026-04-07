 import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Const%20/Colors.dart';

Widget buildPaymentMetohdCard() {
                          return Expanded(
                      child: Container(
                        padding: EdgeInsets.all(20.r),
                     height: 300.h,
                        decoration: BoxDecoration(
                          color: kCardColor,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          spacing: 5.h,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Payment Mix',style: TextStyle(color: Colors.white,fontSize: 18.sp,fontWeight: FontWeight.w500),),
                              const  Divider(color: Colors.white54,thickness: 1,) ,
                              ListView.builder(itemBuilder: (_,_){
                                return  Column(
                            spacing: 5.h,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('CASH',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w300,fontSize: 16.sp),),
                                  Text(' 45%',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500,fontSize: 16.sp),),
                                ],
                              ),
                            ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(10.r),
                              child: LinearProgressIndicator(
                                value: 0.45,
                                backgroundColor: Colors.white24,
                                color: Colors.greenAccent,
                                minHeight: 8.h,
                              ),
                            ),
                             SizedBox(height: 10.h,),
                            ],
                          );
                              },itemCount: 3,shrinkWrap: true,)
                          ],
                        ),
                      ),
                    );
}