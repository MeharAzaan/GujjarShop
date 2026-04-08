import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Const%20/Colors.dart';
import 'package:untitled/Model/Inventry/InventryData.dart';
import 'package:untitled/Widgets/Dashboard/statcard.dart';
import 'package:untitled/Widgets/Inventry/addproduct.dart';

class Inventry extends StatefulWidget {
  const Inventry({super.key});

  @override
  State<Inventry> createState() => _InventryState();
}

class _InventryState extends State<Inventry> {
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
          height: screenheight * 0.085,
          color: kCardColor,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Column(
                  spacing: 3.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Inventry Managment',style: TextStyle(color: Colors.white,fontSize: 24.sp,fontWeight: FontWeight.bold),),
                    Text('Products , Stocks and expiry date   ',style: TextStyle(color: Colors.white54,fontSize: 17.sp),),
                  ],
                ),
              ],
            ),
          ),
        ),
        Padding( // other content 
          padding:  EdgeInsets.all(15.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20.h,
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 20.w,
                children: [
                  Expanded(child: buildStatCard('Total Sales', '15000', 'This month', Icons.shopping_cart)),
                  Expanded(child: buildStatCard('Total Returns', '2000', 'This month', Icons.reddit_rounded)),
                  Expanded(child: buildStatCard('Total Profit', '8000', 'This month', Icons.monetization_on)),
                  Expanded(child: buildStatCard('Total Profit', '8000', 'This month', Icons.monetization_on)),
                ],
              ),
             inventrytable(context),
            ],
          ),
        ),
      
        ],
      )
    );
  }
    
  }
  Widget inventrytable(BuildContext context){
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: Colors.white24, width: 1),  
      ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Product Inventry',style: TextStyle(color: Colors.white,fontSize: 18.sp,fontWeight: FontWeight.w500),),
          Row(
            spacing: 10.w,
            children: [
              SizedBox(
                height: 39.h,
                width: 230.w,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Colors.white54,fontSize: 16.sp),
                    prefixIcon: Icon(Icons.search, color: Colors.white54,size: 20.r,),
                    filled: true,
                    fillColor: Colors.white12,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              ElevatedButton.icon(onPressed: (){
                showDialog(
                   context: context,
                          builder: (context) => const AddProductDialog(),
                             );
              }, label: Text('Add Product',style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.w500),), icon: Icon(Icons.add),style: ElevatedButton.styleFrom(
                backgroundColor: const  Color(0xFF6A5AE0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),)
            ],
          )
        ],
       ),
       DataTable(columns: [
         DataColumn(label: Text('Product Name')),
          DataColumn(label: Text('Quantity')),
           DataColumn(label: Text('Price')),
         DataColumn(label: Text('Stock')),
         DataColumn(label: Text('Expiry Date')),
       ], rows: invantryRow())
      ],
    ),
    );
  }
  
  List<DataRow>invantryRow(){
   return Inventrydata.dummyInventory.map((item) => DataRow(cells: [
     DataCell(Text(item.product)),
     DataCell(Text(item.quantity.toString())),
     DataCell(Text('\$${item.price.toStringAsFixed(2)}')),
     DataCell(Text(item.stock.toString())),
     DataCell(Text('${item.expiryDate.day}/${item.expiryDate.month}/${item.expiryDate.year}')),
   ])).toList();
  }
