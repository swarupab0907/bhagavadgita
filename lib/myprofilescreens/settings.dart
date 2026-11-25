import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/bottomnav/mainscreen.dart';
import 'package:bhagavadgita/bottomnav/profilescreen.dart';
import 'package:bhagavadgita/reusablewidgets/showdailogbox_mrprofile.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:bhagavadgita/settings/aboutus.dart';
import 'package:bhagavadgita/settings/audiosetting.dart';
import 'package:bhagavadgita/settings/helpandsupportscreen.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
   String selectedLanguage = 'Telugu';
    String selectedReminder = 'Daily';
    String selectedTextSize='Medium';
    bool notificationEnabled = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,
      appBar: AppBar(
         backgroundColor: AppColors.cardBackground,
        elevation: 0,
        centerTitle: true,
        leading:IconButton(
          onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileScreen(onBackTap: () {  },)));

          },icon: Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.primary,
            size: 20,
          ),
        ),

         title:CustomText(text: 'Settings',fontSize: 20,color:AppColors.primary,)
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                    border: Border.all(color:AppColors.heading,width: 2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child:
                    Row(
                            children: [
                              Icon(Icons.notifications_none,color: AppColors.primary,size: 22,),
                             SizedBox(width: 10),
                              Expanded(
                                child: CustomText(text: 'Notifications', fontSize: 15, color: AppColors.primary,),),
                              Switch(
                                value: notificationEnabled,activeColor: AppColors.heading,
                                onChanged: (value) {
                                  setState(() {
                                    notificationEnabled = value;
                                  });
                                },
                              ),
                            ],
                          ) 
            ),
            SizedBox(height: 15,),
                 Container(
                  decoration: BoxDecoration(
                    border: Border.all(color:AppColors.heading,width: 2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () async {
            final result = await showDialog<String>(
              context: context,
              builder: (context) {
                return ReusableRadioDialog(
          title: 'Select Language',
          options: [
            'English',
            'Telugu',
            'Hindi',
            'Sanskrit',
          ],
          selectedValue: selectedLanguage,
                );
              },
            );
          
            if (result != null) {
              setState(() {
                selectedLanguage = result;
              });
            }
          },
                        child: profileItem(icon: Icons.language, title: 'Language',value:selectedLanguage,)),
                     SizedBox(height: 5,),
                      GestureDetector(
                       onTap: () async {
            final result = await showDialog<String>(
              context: context,
              builder: (context) {
                return ReusableRadioDialog(
          title: 'Reminders',
          options: [
            'Daily',
            'Weekly',
            'Monthly',
          ],
          selectedValue: selectedReminder,
                );
              },
            );
          
            if (result != null) {
              setState(() {
                selectedReminder = result;
              });
            }
          },
                      
                        child: profileItem(icon: Icons.notifications_active_outlined,title: 'Reminders',value:selectedReminder,)),
                       SizedBox(height: 5,),
                      GestureDetector(
                       onTap: () async {
            final result = await showDialog<String>(
              context: context,
              builder: (context) {
                return ReusableRadioDialog(
          title: 'Text Size',
          options: [
            'Small',
            'Medium',
            'Large',
          ],
          selectedValue: selectedTextSize,
                );
              },
            );
          
            if (result != null) {
              setState(() {
                selectedTextSize = result;
              });
            }
          },
                        child: profileItem(icon: Icons.text_fields,title: 'Text Size',value: selectedTextSize,)),
                         SizedBox(height: 10,),
                      GestureDetector(
                        onTap: () {
                           Navigator.push(context,(MaterialPageRoute(builder: (context)=>AudioSettingsScreen())));
                        },
                        child: profileItem(icon: Icons.volume_up_outlined,title: 'Audio Settings',)),
                         SizedBox(height: 10,),
                         
                      GestureDetector(
                        onTap: () {
                           Navigator.push(context,(MaterialPageRoute(builder: (context)=>AboutScreen())));
                        },
                        child: profileItem(icon: Icons.info_outline,title: 'About SRK Gita',)),
                         SizedBox(height: 10,),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context,(MaterialPageRoute(builder: (context)=>HelpSupportScreen())));
                        },
                        child: profileItem(icon: Icons.help_outline,title: 'Help & Support',)),
                    ],
                  ),
                ),
              
            ],
          ),
        ),
      ),
    );
  }
  Widget profileItem({
  required IconData icon,
  required String title,
  String? value,
  VoidCallback? onTap,
}) {
  return ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 15,vertical: 0,
    ),

    leading: Icon(icon,color: Colors.black,size: 22,
    ),

    title: Text(title,style:TextStyle(fontSize: 15,fontWeight: FontWeight.w500,color: Colors.black,
      ),
    ),

    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (value != null)
          Text(value,style: TextStyle(fontSize: 15,color: AppColors.heading,),
          ),
        SizedBox(width: 5),
        Icon(Icons.chevron_right,color: Colors.grey,size: 25,
        ),
      
      ],
    ),

    onTap: onTap,
  );
}




}

  