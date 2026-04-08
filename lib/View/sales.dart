import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Const%20/Colors.dart';
import 'package:untitled/Model/Sales/salestables.dart';
import 'package:untitled/Widgets/Dashboard/statcard.dart';

class Sales extends StatefulWidget {
  const Sales({super.key});

  @override
  State<Sales> createState() => _SalesState();
}
List<Salestables> salesList = [
  Salestables(id: 1, customerName: 'John Doe', productName: 'Product A', quantity: 2, price: 10.0, total: 20.0, date: DateTime.now()),
  Salestables(id: 2, customerName: 'Jane Smith', productName: 'Product B', quantity: 1, price: 15.0, total: 15.0, date: DateTime.now()),
  Salestables(id: 3, customerName: 'Alice Johnson', productName: 'Product C', quantity: 3, price: 8.0, total: 24.0, date: DateTime.now()),
];
class _SalesState extends State<Sales> {
  @override
  Widget build(BuildContext context) {
    final screenheight = MediaQuery.of(context).size.height;
    final screenwidth = MediaQuery.of(context).size.width;
    return Container(
      color: kBackgroundDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Container( // header containor 
          height: screenheight * 0.089,
          color: kCardColor,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Column(
                  spacing: 3.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Sales Managment',style: TextStyle(color: Colors.white,fontSize: 24.sp,fontWeight: FontWeight.bold),),
                    Text('Bills,returns and sale report  ',style: TextStyle(color: Colors.white54,fontSize: 17.sp),),
                  ],
                ),
              ],
            ),
          ),
        ),
        Padding( // other content 
          padding:  EdgeInsets.all(15.r),
          child: Column(
            spacing: 20.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(// monthly weeklt daily yearly report 
                padding: EdgeInsets.all(10.r),
               // color: kCardColor,
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: Colors.white24, width: 1), 
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  spacing: 7.w,
                  children: [
                    Text('Daily ',style: TextStyle(color: Colors.white54,fontSize: 18.sp,fontWeight: FontWeight.w500),),
                    Text('Weekly',style: TextStyle(color: Colors.white54,fontSize: 18.sp,fontWeight: FontWeight.w500),),
                    Text('Monthly',style: TextStyle(color: Colors.white54,fontSize: 18.sp,fontWeight: FontWeight.w500),),
                    Text('Yearly',style: TextStyle(color: Colors.white54,fontSize: 18.sp,fontWeight: FontWeight.w500),),
                  ],
                ),
              ),
              Row(
                spacing: 20.w,
                children: [
                  Expanded(child: buildStatCard('Total Sales', '15000', 'This month', Icons.shopping_cart)),
                  Expanded(child: buildStatCard('Total Returns', '2000', 'This month', Icons.reddit_rounded)),
                  Expanded(child: buildStatCard('Total Profit', '8000', 'This month', Icons.monetization_on)),
                ],
              ),
               salestable(),
            ],
          ),
        )
        ],
      )
    );
  }
}
   Widget salestable() {
  return Container(
    padding: EdgeInsets.all(10.r),

    decoration: BoxDecoration(
      color: kCardColor,
      borderRadius: BorderRadius.circular(10.r),
    ),
    // Use SingleChildScrollView to prevent horizontal overflow errors
    child: SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: DataTable(
          border: TableBorder(top: BorderSide(color: Colors.white24, width: 1), bottom: BorderSide(color: Colors.white24, width: 1),left: BorderSide(color: Colors.white24, width: 1), right: BorderSide(color: Colors.white24, width: 1)),
        columns: [
          DataColumn(label: Text('Bill No', style: TextStyle(color: Colors.white54, fontSize: 18.sp, fontWeight: FontWeight.w500))),
          DataColumn(label: Text('Customer', style: TextStyle(color: Colors.white54, fontSize: 18.sp, fontWeight: FontWeight.w500))),
          DataColumn(label: Text('Amount', style: TextStyle(color: Colors.white54, fontSize: 18.sp, fontWeight: FontWeight.w500))),
          DataColumn(label: Text('Date', style: TextStyle(color: Colors.white54, fontSize: 18.sp, fontWeight: FontWeight.w500))),
          DataColumn(label: Text('Product Name', style: TextStyle(color: Colors.white54, fontSize: 18.sp, fontWeight: FontWeight.w500))),
          DataColumn(label: Text('Status', style: TextStyle(color: Colors.white54, fontSize: 18.sp, fontWeight: FontWeight.w500))), // Changed duplicate 'Date' to 'Status'
        ],
        rows: salesrow(),
      ),
    ),
  );
}
List<DataRow>salesrow(){
  return salesList.map((e) {
    return DataRow(cells: [
      DataCell(Text(e.id.toString(), style: TextStyle(color: Colors.white54, fontSize: 16.sp))),
      DataCell(Text(e.customerName, style: TextStyle(color: Colors.white54, fontSize: 16.sp))),
      DataCell(Text(e.total.toString(), style: TextStyle(color: Colors.white54, fontSize: 16.sp))),
      DataCell(Text(e.date.toString(), style: TextStyle(color: Colors.white54, fontSize: 16.sp))),
      DataCell(Text(e.productName, style: TextStyle(color: Colors.white54, fontSize: 16.sp))),
      DataCell(Text('Pending', style: TextStyle(color: Colors.white54, fontSize: 16.sp))),
    ]);
  }).toList();
}