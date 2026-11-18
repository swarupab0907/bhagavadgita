import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/auth/resetpassword.dart';
import 'package:bhagavadgita/reusablewidgets/custonbutton.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class ForgotOtpScreen extends StatefulWidget {
  const ForgotOtpScreen({super.key});

  @override
  State<ForgotOtpScreen> createState() => _ForgotOtpScreenState();
}

class _ForgotOtpScreenState extends State<ForgotOtpScreen> {
  TextEditingController controller1=TextEditingController();//user enter cheysina data ni thisukoni acess cheydaniki
TextEditingController controller2=TextEditingController();
TextEditingController controller3=TextEditingController();
TextEditingController controller4=TextEditingController();
 Widget otpBox(FocusNode focusNode,
  TextEditingController controller, FocusNode? previousFocus,) {
    return SizedBox(
      width: 60,
      height: 60,
      child: TextField(
        focusNode: focusNode,
        controller: controller,
        maxLength: 1,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        onChanged: (value) {

  if (value.length == 1) {
    FocusScope.of(context).nextFocus();
  }

  else if (value.isEmpty) {
    if (previousFocus != null) {
      previousFocus.requestFocus();
    }
  }
},
        decoration: InputDecoration(
          counterText: "",border: OutlineInputBorder(),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide(color:Colors.grey,width: 1.5)),
       focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide(color:AppColors.button,width:2))
        ),
      ),
    );
  }
  FocusNode focus1=FocusNode();
  FocusNode focus2=FocusNode();
  FocusNode focus3=FocusNode();
  FocusNode focus4=FocusNode();

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(right:  20,left:20,top:10,bottom: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          CustomText(text: 'Enter Your OTP',fontSize: 25,color: AppColors.heading,),
          SizedBox(height: 50,),
           Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                      otpBox(focus1,controller1,null),
                      SizedBox(width: 15),
                      otpBox(focus2,controller2,focus1),
                      SizedBox(width: 15,),
                      otpBox(focus3,controller3,focus2),
                      SizedBox(width: 15,),
                      otpBox(focus4,controller4,focus3),
                    ],),
                    SizedBox(height: 30,),
                    Row(
              mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          
                        },
                        child: Text('Resend otp',
                        style: TextStyle(color:AppColors.button,fontSize: 18,fontWeight: FontWeight.bold),),
                      ),
                      SizedBox(width: 5,),
                      Text('in 00:45',
                      style: TextStyle(color: Colors.grey,fontSize: 20,fontWeight: FontWeight.bold),),
                    ],
                  ),

                  SizedBox(height: 80,),
                  CustomButton(text:'Verify', onPressed:(){ Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>ResetPassword(),
                        ),
                );}, fontSize:20, borderRadius:20)
          ],
        ),
      ),
    );
  }
}