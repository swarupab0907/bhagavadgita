import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/auth/loginscreen.dart';
import 'package:bhagavadgita/reusablewidgets/custonbutton.dart';
import 'package:bhagavadgita/reusablewidgets/languagecontainer.dart';
import 'package:bhagavadgita/reusablewidgets/logowidget.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selectedLanguage = 'English';
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 40, ),
        child: SizedBox(
          width: double.infinity,
          child: SafeArea(
            child:SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomCircleContainer(child: Image.asset('assets/images/logobh.webp', fit: BoxFit.cover,) ),
                            
                              SizedBox(height: 15),
                              CustomText(
                                text: 'BHAGVAD GITA', fontSize: 25, color: AppColors.button,
                              ),
                              SizedBox(height: 5),
                              CustomText(
                                text: 'Choose Your Language', fontSize: 20, color: AppColors.heading,
                              ),
              
                              SizedBox(height: 20),
                               LanguageOption(language: 'English', icon: Icons.language,
                                 isSelected: selectedLanguage == 'English',
                                 onTap: () {
                                   setState(() {
                                         selectedLanguage = 'English';
                                          });
                                          },
                                              ),
                                SizedBox(height: 15),
                                   LanguageOption(
                                  language: 'తెలుగు (Telugu)',icon: Icons.translate,
                                    isSelected: selectedLanguage == 'Telugu',
                                      onTap: () {
                                       setState(() {
                                           selectedLanguage = 'Telugu';
                                              });
                                       },
                                            ),
                                    SizedBox(height: 15),
              
                                     LanguageOption(
                                           language: 'हिंदी (Hindi)',icon: Icons.translate,
                                            isSelected: selectedLanguage == 'Hindi',
                                                onTap: () {
                                                setState(() {
                                                selectedLanguage = 'Hindi';
                                                     });
                                                  },
                                             ),
              
                                     SizedBox(height: 15),
              
                                    LanguageOption(
                                         language: 'संस्कृत (Sanskrit)', icon: Icons.translate,
                                           isSelected: selectedLanguage == 'Sanskrit',
                                          onTap: () {
                                         setState(() {
                                           selectedLanguage = 'Sanskrit';
                                                     });
                                         },
                                        ),
                                        SizedBox(height: 50),
                                        CustomButton(text: 'Continue', onPressed:(){
                                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                                        }, fontSize:20, borderRadius:25,
                                        )
                                 
              ],),
            ),
          ),
        ),
      )
    );
 
  }
}