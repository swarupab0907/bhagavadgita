import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/auth/forgotpassword.dart';
import 'package:bhagavadgita/auth/otpscreen.dart';
import 'package:bhagavadgita/auth/registrationscreen.dart';
import 'package:bhagavadgita/bottomnav/bottomnav.dart';
import 'package:bhagavadgita/bottomnav/mainscreen.dart';
import 'package:bhagavadgita/reusablewidgets/customtextformfeild.dart';
import 'package:bhagavadgita/reusablewidgets/custonbutton.dart';
import 'package:bhagavadgita/reusablewidgets/logowidget.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
   final _formKey = GlobalKey<FormState>();
  TextEditingController phonenumbercontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  @override
void dispose() {
  phonenumbercontroller.dispose();
  passwordcontroller.dispose();
  super.dispose();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,                                                                                                                       
      body:Stack(
                fit: StackFit.expand,
              children: [ Image.asset('assets/images/loginscreen5.jpg',fit: BoxFit.cover,),
         Form(
        key: _formKey,child:   Column(
        children: [
          Spacer(),
         Container(
            height:400,
            width: double.infinity,
            decoration: BoxDecoration(color:Colors.white,
              borderRadius: BorderRadius.horizontal(left: Radius.circular(20), right: Radius.circular(20),
              ),
            border:Border.symmetric(horizontal: BorderSide(color: AppColors.heading,width: 2))
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 5),
              child: SingleChildScrollView(
                child: Column(
                  
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomCircleContainer(child: Image.asset('assets/images/logobh.webp', fit: BoxFit.cover,),),
                    SizedBox(height: 5,),
                    CustomText(text:'Welcome Back',fontSize:28, ),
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
                SizedBox(height: 5,),
                          CustomTextField(labelText: 'Password',controller:passwordcontroller,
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
                           Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ForgotPassword(),
                        ),
                );
                              },
                              child: CustomText(text: 'Forgot Password',fontSize: 15,color: AppColors.button,))),
                          SizedBox(height:25,),
                          CustomButton(text: 'Login', onPressed:(){
                                         
                          if (_formKey.currentState!.validate()) {
                        String phone = phonenumbercontroller.text.trim();
                        String password = passwordcontroller.text;
                        ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Login Successfully"),
                        ),
                      );

                         Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (context) =>MainScreen())
);
                }
                                        }, fontSize:20, borderRadius:25,
                                        ),
                SizedBox(height: 20,),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            CustomText(text: "If you don't have an account?",fontSize: 15,),
                                            TextButton(onPressed: (){
                                               Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RegistrationScreen(),
                        ),
                );
                                      
                                            }, child:Text('Register',style: TextStyle(color: AppColors.button,fontSize: 18,fontWeight: FontWeight.bold),))
                                          ],
                                        ),
                                        SizedBox(height: 20,),


                                        
                ],),
              ),
            ),
          )
        ],),
        ),
          
          
                ]),
          
            
    );
  }
}