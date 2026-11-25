import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/custonbutton.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  TextEditingController nameController =TextEditingController();
  TextEditingController emailController =TextEditingController();
  TextEditingController phoneController =TextEditingController();
  String selectedGender = 'Female';
  DateTime selectedDate = DateTime(2002, 7, 24);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(onPressed: () {Navigator.pop(context);},
          icon: Icon(Icons.arrow_back_ios_new,color: AppColors.primary,size: 18,
          ),
        ),
        title: CustomText(text: 'Edit Profile',fontSize: 20,color: Colors.black,)
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 15),
              Stack(
                children: [
                  CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.white,
                      child:Image.asset('assets/images/profilephoto5.jpg',fit: BoxFit.cover,)
                    ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      height: 25,
                      width: 25,
                      decoration: BoxDecoration(color:AppColors.heading,shape: BoxShape.circle,border: Border.all(
                        color: Colors.white,width: 2,),
                      ),
                      child:Icon(Icons.camera_alt,size: 13,color: Colors.white,),),
                  ),
                ],
              ),
                 SizedBox(height: 20),
              inputField(label: 'Full Name',controller: nameController,
              ),
               SizedBox(height: 12),
              inputField(label: 'Email Address',controller: emailController,),
                SizedBox(height: 12),
              inputField(label: 'Phone Number',controller: phoneController,keyboardType: TextInputType.phone,maxLength: 10,
               
              ),
              SizedBox(height: 15),
              Align(
                alignment: Alignment.centerLeft,
                child: CustomText(text: 'Gender',fontSize: 15,color: Colors.black,)
              ),
            SizedBox(height: 5),
              Row(
                children: [
                  genderOption('Male'),
                  genderOption('Female'),
                ],
              ),
              SizedBox(height: 15),
              Align(
                alignment: Alignment.centerLeft,
                child: CustomText(text: 'Date Of Birth',fontSize: 15,color: Colors.black,)
              ),
                 SizedBox(height: 5),
              GestureDetector(
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: selectedDate,
                    firstDate: DateTime(1900),
                    lastDate: DateTime.now(),
                  );

                  if (pickedDate != null) {
                    setState(() {
                      selectedDate = pickedDate;
                    });
                  }
                },

                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),

                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.heading.withOpacity(0.5),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Text(
                        '${selectedDate.day.toString().padLeft(2, '0')}-'
                        '${selectedDate.month.toString().padLeft(2, '0')}-'
                        '${selectedDate.year}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),

                      Icon(
                        Icons.calendar_month,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
           SizedBox(height: 20),
              CustomButton(text: 'Save Changes', onPressed:(){
                Navigator.pop(context);
              }, fontSize:15, borderRadius:20),
              SizedBox(height: 10),
              TextButton(onPressed: () {
                  Navigator.pop(context);
                },
                child: CustomText(text: 'Cancel',fontSize: 15,color: AppColors.primary,)
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------Reusable TextField
  Widget inputField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
     final int? maxLength,

  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(text: label,fontSize: 15,color: Colors.black,),
         SizedBox(height: 5),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(contentPadding: const EdgeInsets.symmetric(horizontal: 12,vertical: 10,),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), ),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),borderSide: BorderSide(
                color: AppColors.heading.withOpacity(0.5),),
            ),
          ),
        ),
      ],
    );
  }

  //--------------------------------------Gender Radio Option
  Widget genderOption(String gender) {
    return Expanded(
      child: Row(
        children: [
          Radio<String>(
            value: gender,
            groupValue: selectedGender,
            activeColor: AppColors.heading,
            onChanged: (value) {
              setState(() {
                selectedGender = value!;
              });
            },
          ),
          Text( gender,style:TextStyle(fontSize: 14,color: Colors.black,),
          ),
        ],
      ),
    );
  }
}