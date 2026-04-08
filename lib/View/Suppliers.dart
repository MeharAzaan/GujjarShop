import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Const%20/Colors.dart';
import 'package:untitled/Model/Suppliers/suppliers.dart';

class Suppliers extends StatefulWidget {
  const Suppliers({super.key});

  @override
  State<Suppliers> createState() => _SuppliersState();
}

class _SuppliersState extends State<Suppliers> {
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
              Container(// Suppliers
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
                  spacing: 7+2.w,
                  children: [
                    Text('Purchase Orders ',style: TextStyle(color: Colors.white54,fontSize: 18.sp,fontWeight: FontWeight.w500),),
                    Text('Suppliers',style: TextStyle(color: Colors.white54,fontSize: 18.sp,fontWeight: FontWeight.w500),),
                    Text('Payments',style: TextStyle(color: Colors.white54,fontSize: 18.sp,fontWeight: FontWeight.w500),),
                  ],
                ),
              ),
               supplierCard(context),
            ],
          ),
        ),
      ],
    ),
  );
 }
}
Widget supplierCard(BuildContext context) {
  return Container(
    padding: EdgeInsets.all(20.r),
    decoration: BoxDecoration(
      color: kCardColor,
      borderRadius: BorderRadius.circular(10.r),
      border: Border.all(color: Colors.white24, width: 1),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Supplier Directory',style: TextStyle(color: Colors.white60,fontSize: 16.sp,fontWeight: FontWeight.w600),),
            ElevatedButton.icon(onPressed: (){
              showAddSupplierDialog(context);
            }, label: Text('Add Supplier'), icon: Icon(Icons.add),style: ElevatedButton.styleFrom(backgroundColor: Colors.lightBlue),)
          ],
        ),
        DataTable(
          sortColumnIndex: 0,
          sortAscending: true,
          border: TableBorder(top: BorderSide(color: Colors.white24, width: 1), bottom: BorderSide(color: Colors.white24, width: 1),left: BorderSide(color: Colors.white24, width: 1), right: BorderSide(color: Colors.white24, width: 1)),
          
          columns: [
          DataColumn(label: Text('Name', style: TextStyle(color: Colors.white54, fontSize: 18.sp, fontWeight: FontWeight.w500))),
          DataColumn(label: Text('Phone Number', style: TextStyle(color: Colors.white54, fontSize: 18.sp, fontWeight: FontWeight.w500))),
          DataColumn(label: Text('Item', style: TextStyle(color: Colors.white54, fontSize: 18.sp, fontWeight: FontWeight.w500))),
          DataColumn(label: Text('Pending Dues', style: TextStyle(color: Colors.white54, fontSize: 18.sp, fontWeight: FontWeight.w500))),
        ], rows: rows),
      ],
    ),
  ); 
}
List<DataRow> rows = SuppliersData.dummySuppliers.map((supplier) {
  return DataRow(cells: [
    DataCell(Text(supplier.name, style: TextStyle(color: Colors.white70, fontSize: 16.sp))),
    DataCell(Text(supplier.phonenNo, style: TextStyle(color: Colors.white70, fontSize: 16.sp))),
    DataCell(Text(supplier.item, style: TextStyle(color: Colors.white70, fontSize: 16.sp))),
    DataCell(Text(supplier.pendingDues, style: TextStyle(color: Colors.white70, fontSize: 16.sp))),
  ]);
}).toList();
void showAddSupplierDialog(BuildContext context) {
  // Controllers to retrieve text
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final itemController = TextEditingController();
  final duesController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: kCardColor, // Matches your card background
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
          side: const BorderSide(color: Colors.white24, width: 1),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 400.w), // Keeps it centered and clean on Windows
          child: Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add New Supplier',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20.h),
                
                // Minimalist Input Fields
                _buildSimpleTextField(nameController, 'Supplier Name'),
                SizedBox(height: 12.h),
                _buildSimpleTextField(phoneController, 'Phone Number'),
                SizedBox(height: 12.h),
                _buildSimpleTextField(itemController, 'Item Name'),
                SizedBox(height: 12.h),
                _buildSimpleTextField(duesController, 'Pending Dues'),
                
                SizedBox(height: 25.h),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Cancel', style: TextStyle(color: Colors.white54, fontSize: 14.sp)),
                    ),
                    SizedBox(width: 10.w),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent, // Matches your "Add Supplier" button color
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                      ),
                      onPressed: () {
                        // Logic to add to your list
                        Navigator.pop(context);
                      },
                      child: Text('Save Supplier', style: TextStyle(color: Colors.white, fontSize: 14.sp)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

// Minimalist text field to reduce widget tree depth
Widget _buildSimpleTextField(TextEditingController controller, String hint) {
  return TextField(
    controller: controller,
    style: const TextStyle(color: Colors.white),
    cursorColor: Colors.blueAccent,
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white38),
      filled: true,
      fillColor: kBackgroundDark.withOpacity(0.5),
      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: Colors.white12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: const BorderSide(color: Colors.blueAccent, width: 1.5),
      ),
    ),
  );
}