import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/auth/forgototpscreen.dart';
import 'package:bhagavadgita/reusablewidgets/customtextformfeild.dart';
import 'package:bhagavadgita/reusablewidgets/custonbutton.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
   final _formKey = GlobalKey<FormState>();
   TextEditingController phonenumbercontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,child:  Padding(
        padding: const EdgeInsets.only(top: 80,left: 20,right: 20,bottom: 20),
        child: SingleChildScrollView(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
            
            children: [
            CustomText(text: 'Forgot PassWord',fontSize: 25,color: AppColors.heading,),
            SizedBox(height: 10,),
            CustomText(text: 'Input your verified phone credentials and we\nwill transmit an SMS containg instructions.',
            fontSize: 15,color:Colors.grey),
            SizedBox(height: 10,),
            Image.asset('assets/images/forgotpasswordimg.jpg',height: 200,width: 200,),
          Align(
            alignment: AlignmentGeometry.centerLeft,
            child: CustomText(text: 'Mobile Number',fontSize: 20,)),
            SizedBox(height: 10,),
            CustomTextField(labelText: 'Phone Number',controller:phonenumbercontroller ,
                           keyboardType: TextInputType.phone,
                           counterText: '',
                           inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                           maxLength: 10,
                            validator: (value) {
                            if (value == null || value.isEmpty) {
                  return "Enter your phone number";
                            }
                  
                           if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                          return "Enter valid 10 digit phone number";
                  }
                            return null;
                          },
                  
                  ),
                  SizedBox(height: 40,),
                  CustomButton(text:'Send OTP', onPressed:(){
                                   
                          if (_formKey.currentState!.validate()) {
                        String phone = phonenumbercontroller.text.trim();
                        ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("OTP Send Successfully"),
                        ),
                      );

                          Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>ForgotOtpScreen(),
                        ),
                );
                }
                  }, fontSize:20, borderRadius:20)
          ],),
        ),
      ),),
    );
  }
}