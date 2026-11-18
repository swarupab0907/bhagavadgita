
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/custonbutton.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class OtpScreen extends StatefulWidget {
//  final String Phonenumber;
   const OtpScreen({super.key,
  // required this.Phonenumber,
   });
 
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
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
    return SafeArea(
      child: Scaffold(
       backgroundColor: AppColors.cardBackground,
       body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15,vertical:50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                
                  Text('Verify OTP',style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.bold),),
                  SizedBox(height: 10,),
                  Container(height: 150,width: 150,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(30),color: AppColors.cardBackground
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(30),
                    child: Image.asset('assets/images/otpscreenlock1.jpg',fit:BoxFit.fill,)),
                  ),
                  SizedBox(height: 10,),
                  Text('Enter the 4 digits code sent to',style: TextStyle(color: Colors.grey,fontSize: 15,fontWeight: FontWeight.bold),),
                  SizedBox(height: 5,),
                  Text('9638527411',
                   // '+91 ${widget.Phonenumber}'
                  style: TextStyle(color: Colors.grey,fontSize: 15,fontWeight: FontWeight.bold),),
                  SizedBox(height: 20,),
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
                  SizedBox(height: 20,),
                  Row(
              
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
              SizedBox(height: 40,),
             CustomButton(text: 'Verify OTP', onPressed:(){
              final snackBar = ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor:Color.fromARGB(255, 246, 202, 239),
                  behavior: SnackBarBehavior.floating,
                  margin: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                    bottom: 40,
                  ),
                  duration: const Duration(seconds: 1),
                  content: Row(
                    children: [
                      const Icon(
              Icons.check_circle_outline,
              color: Colors.green,
                      ),
                      const SizedBox(width: 10),
                      const Text(
              "Verified Successfully",
              style: TextStyle(
                color:Colors.black,
                fontSize: 15,
              ),
                      ),
                    ],
                  ),
                ),
              );
                        snackBar.closed.then((reason) {
              if (!mounted) return;
                          
              // Navigator.pushReplacement(
              //   // ignore: use_build_context_synchronously
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => const BottomNav(initialIndex: 0,),
              //   ),
              // );
                          }
                          );
             }, fontSize:20, borderRadius:20)
              
                ],
              ),
            ),
          ),
       
      ),
    );
  }
}