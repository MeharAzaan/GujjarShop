import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Const%20/Colors.dart';
import 'package:untitled/View/Dashboard.dart';
import 'package:untitled/View/Inventry.dart';
import 'package:untitled/View/POSBilling.dart';
import 'package:untitled/View/Suppliers.dart';
import 'package:untitled/View/sales.dart';

class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  List<String> menuItems = ['Dashboard', 'Products', 'Orders', 'Customers', 'Settings','Purchase'];
  List<IconData> menuIcons = [Icons.dashboard, Icons.shopping_bag, Icons.receipt_long, Icons.people, Icons.settings,Icons.shopping_cart];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: kBackgroundDark,
        body: Row( // is ko nhi cherna 
          children: [
            Container(
              padding: EdgeInsets.all(5),
              width: screenWidth * 0.16, // 20% of the screen width
              decoration: BoxDecoration(
                color: kBackgroundDark,
                border: BoxBorder.fromLTRB(right: BorderSide(color: Colors.white24),),
                  
              ),
              child: Padding(
                padding:  EdgeInsets.all(8.0.r),
                child: Column(
                  spacing: 8.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('GUJJAR STORE',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18.sp),),
                    Text('Grocery Store',style: TextStyle(color: Colors.white54,fontSize: 17.sp),),
                    Divider(color: Colors.white24,thickness: 1.sp,),
                     const Text('MENU',style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600),),
                     ListView.builder(
                      shrinkWrap: true,
                      itemCount: menuItems.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: Icon(menuIcons[index], color: selectedIndex == index ? kPurpleColor : Colors.white54,size: 20.r,),
                          title: Text(menuItems[index], style: TextStyle(color: selectedIndex == index ? kPurpleColor : Colors.white54,fontSize: 17.sp)),
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        );
                      },   
                     ),   
                  ],

                ),
              ),
            ),
            Expanded(child: Dashboard()),
          ],
        ),
      ),
    );
  }
}