import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Const%20/Colors.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}
 const Text  dede = Text('Dede',style: TextStyle(color: kPurpleColor),);
class _SigninState extends State<Signin> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: kBackgroundDark,
      body: Center(
        child: Container(
           height: screenHeight * 0.7,
           width: screenHeight * 0.7,
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: kCardColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white24,width: 1),
          ),
          child: Wrap(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column( // main column 
                spacing: 20,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                Row(
                  spacing: 10,
                  mainAxisSize: MainAxisSize.min,
                //  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                   const Icon(Icons.shopping_cart_checkout_sharp,color: kPurpleColor,size: 27,),
                   Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                  children: [
                    const Text('Gujjar Store',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold),),
                    const Text('Sign in to continue',style: TextStyle(color: kSecondaryTextColor,fontSize: 14),),
                  ],
                   )
                  ],
                ),
                 textfeildandtext(text: 'Email/ User name ', hinttext: 'Enter your email or username'),
                 textfeildandtext(text: 'Password', hinttext: 'Enter your password'),
                 SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: () {
                
                  },style: ElevatedButton.styleFrom(backgroundColor: kPurpleColor),
                   child: const Text('Sign In',style: TextStyle(color: Colors.white),)
                  ,)),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 5,
                     children: [
                       Text('Already have an account? ',style: TextStyle(color: Colors.white,fontSize: 18.sp),),
                        Text('Login',style: TextStyle(color: kPurpleColor,fontSize: 18.sp,fontWeight: FontWeight.bold),)
                     ],
                   )

                   ],
                            
                          ),
              ),
            ],
          )
        )

      ),
    );
  }
}
Widget textfeildandtext({required String text , required String hinttext,}){
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 13.h,
    children: [
      Text(text,style: TextStyle(color: Colors.white54),),
      TextField(
        style: TextStyle(color: Colors.white54),
        decoration: InputDecoration(
          hintText: hinttext,
          hintStyle: TextStyle(color: kSecondaryTextColor, fontSize: 14),
          fillColor: kInputBackgroundColor,
          filled: true,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide(color: Colors.grey,width: 1),
          ),
        ),
      )
    ],
  );
}