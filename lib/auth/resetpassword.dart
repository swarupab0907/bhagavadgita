import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/auth/loginscreen.dart';
import 'package:bhagavadgita/reusablewidgets/customtextformfeild.dart';
import 'package:bhagavadgita/reusablewidgets/custonbutton.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  TextEditingController passwordcontroller=TextEditingController();
    TextEditingController confirmpasswordcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 90,horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
           mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(text: 'Reset Password',color:AppColors.heading,fontSize: 25,),
              SizedBox(height: 10,),
              CustomText(text: 'Enter you new password',color: Colors.grey,fontSize: 15,),
               SizedBox(height: 10,),
                CustomTextField(labelText: 'Password',
                controller:passwordcontroller,
                          counterText: '',
                          maxLength: 6,
                          isPassword: true,
                           validator: (value) {
                
                    if (value == null || value.isEmpty) {
                      return "Enter your password";
                    }
                
                    if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                
                    return null;
                  },
                  
                          ),
                          SizedBox(height: 20,),
                         
                CustomTextField(labelText: 'Confirm Password',controller:confirmpasswordcontroller,
                          counterText: '',
                          maxLength: 6,
                          isPassword: true,
                           validator: (value) {
                
                    if (value == null || value.isEmpty) {
                      return "Enter your password";
                    }
                
                    if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                
                    return null;
                  },
                  
                          ),
                          SizedBox(height: 40,),
                          CustomButton(text: 'Confirm', onPressed:(){Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>LoginScreen(),
                        ),
                );}, fontSize:20, borderRadius:20)
            ],
          ),
        ),
      ),
    );
  }
}