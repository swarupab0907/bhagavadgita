
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/auth/loginscreen.dart';
import 'package:bhagavadgita/bottomnav/mainscreen.dart';
import 'package:bhagavadgita/reusablewidgets/customtextformfeild.dart';
import 'package:bhagavadgita/reusablewidgets/custonbutton.dart';
import 'package:bhagavadgita/reusablewidgets/logowidget.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
   final _formKey = GlobalKey<FormState>();

  TextEditingController namecontroller=TextEditingController();
   TextEditingController emailController=TextEditingController();
  TextEditingController phonenumbercontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  @override
void dispose() {
  namecontroller.dispose();
  emailController.dispose();
  phonenumbercontroller.dispose();
  passwordcontroller.dispose();
  super.dispose();
}


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body:
        // Stack(
        //          // fit: StackFit.expand,
        //         children: [ Image.asset('assets/images/registrationscreen.png',fit: BoxFit.cover,),
           Form(
          key: _formKey,child:  
           SingleChildScrollView(
             child: Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 30),
               child: Column(
                       children: [
                Padding(padding: EdgeInsetsGeometry.symmetric(horizontal:20,vertical: 10)),
               Container(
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
                          SizedBox(height: 3,),
                           CustomText(text:'Register',fontSize: 25, ),
                       SizedBox(height: 5,),
                      CustomTextField(labelText: 'Full Name',controller:namecontroller,
                      validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter your name";
                            }
                            return null;
                          },
                          
                      ),
                        SizedBox(height: 5,),
                       CustomTextField(labelText: 'Email',controller: emailController,
                       validator: (value) {
                      
                          if (value == null || value.isEmpty) {
                            return "Enter your email";
                          }
                      
                          if (!value.contains("@")) {
                            return "Enter a valid email";
                          }
                      
                          if (!value.contains(".")) {
                            return "Enter a valid email";
                          }
                      
                          return null;
                        },
                      
                       ),
                       SizedBox(height: 5,),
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
                               
                                SizedBox(height: 20,),
                                CustomButton(text: 'Register', onPressed:(){
                                               
                                if (_formKey.currentState!.validate()) {
                              String name = namecontroller.text.trim();
                              String email = emailController.text.trim();
                              String phone = phonenumbercontroller.text.trim();
                              String password = passwordcontroller.text;
                              ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Registerd Successfully"),
                              ),
                            );
                       
                                Navigator.push(context,MaterialPageRoute(builder: (context) =>MainScreen(),),
                      );
                      }
                                              }, fontSize:20, borderRadius:25,
                                              ),
                      SizedBox(height: 5,),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  CustomText(text: 'If you have an account?',fontSize: 15,),
                                                  TextButton(onPressed: (){
                                                     Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                      );
                                                  }, child:Text('Login',style: TextStyle(color: AppColors.button,fontSize: 18,fontWeight: FontWeight.bold),))
                                                ],
                                              ),
                       
                                              SizedBox(height: 20,),
                                            
                      ],),
                    ),
                  ),
                )
                       ],),
             ),
           ),
          ),
            
            
                  // ]),
        
            
              
      ),
    );
  }
}



