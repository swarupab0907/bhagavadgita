import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/auth/loginscreen.dart';
import 'package:bhagavadgita/myprofilescreens/editprofile.dart';
import 'package:bhagavadgita/myprofilescreens/readinghistory.dart';
import 'package:bhagavadgita/myprofilescreens/savedslokas.dart';
import 'package:bhagavadgita/myprofilescreens/settings.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:bhagavadgita/slokas/chaptersinsideslokas1.dart';
import 'package:bhagavadgita/slokas/slokasscreen2.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback onBackTap;

  const ProfileScreen({
    super.key,
    required this.onBackTap,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool dailyReminder = true;

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,
      appBar: AppBar(
        backgroundColor:AppColors.cardBackground,
        elevation: 0,
       leading: IconButton(
  onPressed:
  //  (){
  //   Navigator.push(context, MaterialPageRoute(builder: (context)=>SlokasScreen(chapter: ,)));
  // },
  widget.onBackTap,//In state ful widget we call like this,
  icon: const Icon(Icons.arrow_back),
),
        centerTitle: true,
        title:Text('My Profile',style: TextStyle(color: Color(0xFF4B1D73),fontWeight: FontWeight.bold,fontSize: 22,),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(gradient: const LinearGradient(
                    colors: [
                      Color(0xFFEAD9FF),
                      Color(0xFFFFF0E0),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.white,
                      child:Image.asset('assets/images/profilephoto5.jpg',fit: BoxFit.cover,)
                    ),
                    SizedBox(height: 15),
                    CustomText(text: 'Swarupa',fontSize: 22,color: AppColors.heading,),
                   SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.mail_outline,size: 18,color:AppColors.heading,
                        ),
                        SizedBox(width: 6),
                       CustomText(text: 'swaruu@gmail.com',fontSize: 14,color: AppColors.heading,)
                      ],
                    ),
                    SizedBox(height: 15),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,MaterialPageRoute(builder: (context) => const EditProfileScreen(),
      ),
    );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric( horizontal: 18, vertical: 8,),
                        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: AppColors.button,width: 2)),
                        child:Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.edit_outlined,size: 16,color:AppColors.heading),
                            SizedBox(width: 6),
                            CustomText(text:'Edit Profile',color: AppColors.heading,)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25),
              _profileOption(
                icon: Icons.favorite_rounded,
                title: 'Saved Slokas',
                subtitle: 'Your favorite Bhagavad Gita verses',
                onTap: (){
                   Navigator.push(context,MaterialPageRoute(builder: (context) => const SavedSlokasScreen(),
      ),
    );
                }
              ),
              _profileOption(
                icon: Icons.history_rounded,
                title: 'Reading History',
                subtitle: 'Recently read slokas and chapters',
                 onTap: (){
                   Navigator.push(context,MaterialPageRoute(builder: (context) => const ReadingHistoryScreen(),
      ),
    );
                 }
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE8D5F5),),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 15,vertical: 5,
                  ),
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: const Color(0xFFF3E5FF),borderRadius: BorderRadius.circular(12),
                    ),
                    child:Icon(Icons.notifications_active_outlined,color:AppColors.heading
                    ),
                  ),
                  title:CustomText(text: 'Daily Remainder',color: AppColors.heading,),
                  subtitle:CustomText(text: 'Daliy Bhagavad Gita reading remainder',
                  fontSize: 11,
                  color: const Color.fromARGB(255, 209, 209, 209),
                  ),
                  trailing: Switch(value: dailyReminder,
                    activeColor:AppColors.heading,
                    onChanged: (value) {
                      setState(() {
                        dailyReminder = value;
                      });
                    },
                  ),
                ),
              ),
               _profileOption(
                  icon: Icons.settings_outlined,
                  title: 'Settings',
                  subtitle: 'App preferences and notifications',
                   onTap: (){
                     Navigator.push(context,MaterialPageRoute(builder: (context) => const SettingsScreen(),
      ),
    );
 
                   }
              ),
                 SizedBox(height: 15),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(color:AppColors.cardBackground,borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFFFD6D6),
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 15,vertical: 5,
                  ),
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: const Color(0xFFFFEEEE),borderRadius: BorderRadius.circular(12),
                    ),
                    child:Icon(Icons.logout_rounded,color: Colors.red,
                    ),
                  ),
                  title:Text('Logout', style: TextStyle( fontWeight: FontWeight.bold, color: Colors.red,
                    ),
                  ),
                  subtitle:Text('Sign out from your account',style: TextStyle(fontSize: 12),),
                  trailing:Icon( Icons.arrow_forward_ios_rounded, size: 16,color: Colors.red,
                  ),
                 onTap: () {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),

        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEEEE),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(
                Icons.logout_rounded,
                color: Colors.red,
                size: 30,
              ),
            ),

            SizedBox(height: 15),
            CustomText(text: 'Logout',fontSize: 20,color: AppColors.heading,),
             SizedBox(height: 10),
                Center(
                  child: CustomText(text: 'Are you sure you want to logout from your account?',
                  fontSize: 15,color:Colors.grey,),
                ),
             SizedBox(height: 25),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(side:BorderSide(color:AppColors.primary,
                      ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child:CustomText(text:'Cancel',fontSize: 15,color:AppColors.primary,)
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      //sforegroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child:CustomText(text: 'Logout',fontSize: 15,)
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
},
                ),
              ),
            
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable Profile Option
  Widget _profileOption({
    required IconData icon,
    required String title,
    required String subtitle,
     required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color:AppColors.cardBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Color(0xFFE8D5F5),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5,),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: const Color(0xFFF3E5FF),borderRadius: BorderRadius.circular(12),
          ),
          child: Icon( icon, color:AppColors.heading),),
        title: Text(
          title, style:TextStyle(fontWeight: FontWeight.bold,color:AppColors.heading
          ),
        ),
        subtitle: Text(
          subtitle,style:TextStyle( fontSize: 12,
            color: Colors.grey,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,size: 16, color:AppColors.primary,
        ),
        onTap:onTap,
      ),
    );
  }
}