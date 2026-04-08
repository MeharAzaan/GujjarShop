import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Const%20/Colors.dart';
import 'package:untitled/Widgets/Dashboard/paymentstats.dart';
import 'package:untitled/Widgets/Dashboard/statcard.dart';
String getCurrentDate() {
  return DateTime.now().toString().split(' ')[0];
}
final ans = getCurrentDate();
String selectedPeriod = 'Today';
class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}
class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final screenheight = MediaQuery.of(context).size.height;
    return Container(
      color: kBackgroundDark,
      child: Column(
        children: [
        Container(
          height: screenheight * 0.08,
          color: kCardColor,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Column(
                  spacing: 3.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Dashboard',style: TextStyle(color: Colors.white,fontSize: 24.sp,fontWeight: FontWeight.bold),),
                    Text('Welcome Back, Gujjar . $ans',style: TextStyle(color: Colors.white54,fontSize: 17.sp),),
                  ],
                ),
              ],
            ),
          ),
        ),
        Expanded(child: Container(
          padding: EdgeInsets.all(20.r),
          color: kBackgroundDark,
          child: Column(
            spacing: 10.h,
            children: [
              Row( // child 1 
                spacing: 20.w,
                children: [
                  Expanded(child: buildStatCard('Total Sales', '\$10,000', '↑ 12% from last month', Icons.monetization_on)),
                  Expanded(child: buildStatCard('Total Orders', '150', '↑ 8% from last month', Icons.receipt)),
                  Expanded(child: buildStatCard('Total Customers', '250', '↑ 5% from last month', Icons.people)),
                  Expanded(child: buildStatCard('Low Stock', '5 Items', '2 items below threshold', Icons.warning, isAlert: true)),
                ],
              ),
                Row(
                  spacing: 10.r,
                  children: [
                    Container(
                      padding: EdgeInsets.all(20.r),
                      height: 300.h,
                      width: screenwidth*0.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: kCardColor,
                      ),
                      child: Column( // saled overvoiew
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4.h,
                        children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Sales Overview',style: TextStyle(color: Colors.white,fontSize: 18.sp,fontWeight: FontWeight.w600 ),),
                            Container(
                            padding: EdgeInsets.symmetric(horizontal: 12.w), // Better internal spacing
                             decoration: BoxDecoration(
                                color: kCardColor,
                           borderRadius: BorderRadius.circular(10.r),
                         border: Border.all(color: Colors.white24, width: 1), // Thinner, subtle border
                         boxShadow: [
                         BoxShadow(
                          color: Colors.black26,
                           blurRadius: 4,
                           offset: Offset(0, 2),
                                  ),
                                 ],
                                ),
                                child: DropdownButtonHideUnderline( // 1. Removes the default ugly line
                                  child: DropdownButton<String>(
                                  value: selectedPeriod, // Use your state variable here
                                  dropdownColor: kCardColor, // 2. Background of the menu popup
                                    icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.greenAccent, size: 18.sp), // 3. Custom Icon
                                   borderRadius: BorderRadius.circular(10.r), // 4. Rounds the popup menu corners
                                 style: TextStyle(
                                    color: Colors.white,
                                   fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
                                              ),
                                              // 5. Removes the "tap target" extra padding for a slim look
                                               isDense: true, 
                                            items: ['Today', 'This Week', 'This Month'].map((String value) {
                                          return DropdownMenuItem<String>(
                                          value: value,
                                      child: Text(value),
                                          );
                                         }).toList(),
                                  onChanged: (String? newValue) {
                                           setState(() {
                                         selectedPeriod = newValue!;
                                                  });
                                                      },
                                           ),
                                            ),
                                               )

                          ],
                        ),
                        Divider(color:Colors.white54,thickness: 1.h,),
                         Text('124000',style: TextStyle(color: Colors.white,fontSize: 28.sp,fontWeight: FontWeight.w500),),
                        ],
                         
                      )
                    ),
                    buildPaymentMetohdCard(),
                  ],
                ),
                  Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(10.r),
                      height: 400.h,
                      decoration: BoxDecoration(
                        color: kCardColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        spacing: 8.h,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('⚠️ Low Stock Alert',style: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.w500,color: Colors.yellow)),
                              TextButton(onPressed: (){}, child: Text('View All',style: TextStyle(color: Colors.greenAccent,fontSize: 14.sp),))
                            ],
                          )
                        ,
                           Divider(color: Colors.white54,height: 1.h,),
                         Expanded(
  child: ListView.builder(
    itemCount: 10,
    shrinkWrap: true,
    padding: EdgeInsets.symmetric(vertical: 8.h),
    itemBuilder: (_, index) {
      return Padding(
        padding: EdgeInsets.only(bottom: 8.h),
        child: ListTile(
          tileColor: Colors.transparent,
          hoverColor: Colors.white30,
          onTap: () {}, // Required for hover to wor
          title: Text(
            'Basmati Rice',
            style: TextStyle(
              color: Colors.white, 
              fontSize: 16.sp, 
              fontWeight: FontWeight.w600
            ),
          ),
          subtitle: Text(
            'Quantity left : 2',
            style: TextStyle(color: Colors.redAccent, fontSize: 13.sp),
          ),
          trailing: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.greenAccent.withOpacity(0.5)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
            ),
            child: Text(
              'Reorder',
              style: TextStyle(color: Colors.greenAccent, fontSize: 12.sp),
            ),
          ),
        ),
      );
    },
  ),
)
                        ],
                      
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(10.r),
                      height: 400.h,
                      margin: EdgeInsets.only(left: 20.w),
                      decoration: BoxDecoration(
                        color: kCardColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        spacing: 8.h,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Udhaar Pending',style: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.w500,color: Colors.yellow)),
                              TextButton(onPressed: (){}, child: Text('View All',style: TextStyle(color: Colors.greenAccent,fontSize: 14.sp),))
                            ],
                          )
                        ,
                           Divider(color: Colors.white54,height: 1.h,),
                         Expanded(
  child: ListView.builder(
    itemCount: 10,
    shrinkWrap: true,
    padding: EdgeInsets.symmetric(vertical: 8.h),
    itemBuilder: (_, index) {
      return Padding(
        padding: EdgeInsets.only(bottom: 8.h),
        child: ListTile(
          onTap: () {}, // Required for hover to wor
          title: Text(
            'Basmati Rice',
            style: TextStyle(
              color: Colors.white, 
              fontSize: 16.sp, 
              fontWeight: FontWeight.w600
            ),
          ),
          subtitle: Text(
            'Quantity left : 2',
            style: TextStyle(color: Colors.redAccent, fontSize: 13.sp),
          ),
          trailing: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.greenAccent.withOpacity(0.5)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
            ),
            child: Text(
              'Reorder',
              style: TextStyle(color: Colors.greenAccent, fontSize: 12.sp),
            ),
          ),
        ),
      );
    },
  ),
)
                        ],
                      
                      ),
                    ),
                  ),
                ],
               )
             
            ],
          ) ,
        )),
        
        ],
      ),
    );
  }
}
                  