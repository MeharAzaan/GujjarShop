import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Const%20/Colors.dart';
import 'package:untitled/Widgets/Dashboard/statcard.dart';

class POS extends StatefulWidget {
  const POS({super.key});

  @override
  State<POS> createState() => _POSState();
}

class _POSState extends State<POS> {
  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final screenheight = MediaQuery.of(context).size.height;
    return Container(
      child: Row(
        children: [
          Container(  
            color: kBackgroundDark,
            width: screenwidth * 0.6,
            child: Padding(
              padding:  EdgeInsets.all(10.r),
              child: Column(
                spacing: 15.h,
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Search products...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white24,
                     contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                    ),
                  ),
                  Expanded(child: GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5,mainAxisSpacing: 10.h,crossAxisSpacing: 10.h), itemBuilder: (context,index){
                   return InkWell(
                    onTap: () {
                      
                    },
                    hoverColor: Colors.yellow,
                    child: buildStatCard('dede', 'bode','uats', Icons.shop_outlined));
                  },shrinkWrap: true,itemCount: 10)),
                ],
              ),
            ),
          ),
          Expanded(child: Container(
            color: kCardColor,
             child: Padding(
               padding:  EdgeInsets.only(top: 20.h,bottom: 20.h,left: 10.w,right: 10.w),
               child: Column(
                spacing: 20.h,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Current Bill',style: TextStyle(color: Colors.white,fontSize: 20.sp,fontWeight: FontWeight.w500),),
                      ElevatedButton.icon(style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent.withOpacity(0.15),side: BorderSide(color: Colors.redAccent.shade400)    ,
                      ), onPressed: (){showCompleteSale(context);},label: Text('Clear',style: TextStyle(
                        color: Colors.redAccent.shade400,
                        fontSize: 15.sp,
                      ),),icon: Icon(Icons.cancel,color: Colors.redAccent.shade100,size: 18.sp,),)
                    ],
                  ),
                   TextField(
                    decoration: InputDecoration(
                      hintText: 'Customer Name (Optional)',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: BorderSide(color:Colors.grey ),
                      ),
                      filled: true,
                      fillColor: kInputBackgroundColor,
                     contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                    ),
                   ),
                   Divider(color: Colors.white24,),
                   Expanded(child: ListView.builder(
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          ListTile(
                            title: Text('Product $index',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18.sp),),
                            subtitle: Text('₹ 100.00',style: TextStyle(color: Colors.white,fontSize: 15.sp)),
                           // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),side: BorderSide(color: Colors.white10)),
                            tileColor: kCardColor,
                            trailing: Row(
                              spacing: 10.w,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(decoration: BoxDecoration(
                                  color: Colors.white10, 
                                  borderRadius: BorderRadius.circular(5)
                                ), padding: EdgeInsets.all(5.r),child: Icon(Icons.add, color: Colors.white54, size: 22.sp)),
                                 Text('x1',style: TextStyle(color: Colors.white54,fontSize: 18.sp),),  
                                Container( decoration: BoxDecoration(
                                  color: Colors.white10,
                                  borderRadius: BorderRadius.circular(5)
                                ), padding: EdgeInsets.all(5.r),child: Icon(Icons.remove, color: Colors.redAccent.shade200, size: 22.sp)),
                              ],
                            ),
                          ),
                          Divider(color: Colors.white24,)
                        ],
                      );
                    },
                  )),
                    Wrap(
                      children: [Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total: ₹ 500.00',style: TextStyle(color: Colors.white,fontSize: 18.sp,fontWeight: FontWeight.bold),),
                          ElevatedButton(onPressed: (){showCompleteSale(context);},style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.withOpacity(0.15),side: BorderSide(color: Colors.greenAccent)    ,
                          ), child: Text('Complete Sale',style: TextStyle(color: Colors.greenAccent,fontSize: 15.sp),),)
                        ],
                      ),
                      ]
                    )
                ],
               ),
             ),
          )),
        ],
      ),
    );
  }
}
void showCompleteSale(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: kBackgroundDark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 450,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("📄 Complete Sale", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close, color: Colors.white54)),
              ],
            ),
            const Divider(color: Colors.white10),

            // Pricing Summary
            Container(
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(color: kCardColor, borderRadius: BorderRadius.circular(10)),
              child: Column(
                children: [
                  _row("Subtotal", "₹ 847.00", Colors.white70),
                  _row("Discount", "- ₹ 47.00", Colors.greenAccent),
                  const Divider(color: Colors.white10),
                  _row("Total", "₹ 800.00", const Color(0xFF8B80F9), isBold: true),
                ],
              ),
            ),

            // Payment Modes
            Row(
              children: [
                _payItem("💵 Cash", true),
                const SizedBox(width: 10),
                _payItem("📱 UPI", false),
                const SizedBox(width: 10),
                _payItem("🤝 Udhaar", false),
              ],
            ),

            // Inputs
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  _input("Amount Received", "1000"),
                  const SizedBox(width: 15),
                  _input("Change", "200.00", isGreen: true),
                ],
              ),
            ),

            // Footer
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel", style: TextStyle(color: Colors.white38))),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green.withOpacity(0.15), side: const BorderSide(color: Colors.green)),
                  child: const Text("✔ Print & Complete", style: TextStyle(color: Colors.greenAccent)),
                ),
              ],
            )
          ],
        ),
      ),
    ),
  );
}

// Minimal Helpers to keep the main block clean
Widget _row(String l, String v, Color c, {bool isBold = false}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(l, style: const TextStyle(color: Colors.white60)),
        Text(v, style: TextStyle(color: c, fontSize: isBold ? 18 : 14, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
      ]),
    );

Widget _payItem(String title, bool active) => Expanded(
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
            color: kCardColor, 
            borderRadius: BorderRadius.circular(8), 
            border: Border.all(color: active ? const Color(0xFF8B80F9) : Colors.white10)),
        child: Center(child: Text(title, style: TextStyle(color: active ? const Color(0xFF8B80F9) : Colors.white54, fontSize: 12))),
      ),
    );

Widget _input(String label, String val, {bool isGreen = false}) => Expanded(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 11)),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.all(12),
          width: double.infinity,
          decoration: BoxDecoration(color: kCardColor, borderRadius: BorderRadius.circular(8)),
          child: Text(val, style: TextStyle(color: isGreen ? Colors.greenAccent : Colors.white)),
        ),
      ]),
    );