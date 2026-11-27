
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/auth/languagesscreen.dart';
import 'package:bhagavadgita/auth/loginscreen.dart';
import 'package:bhagavadgita/reusablewidgets/custonbutton.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

  final PageController pageController = PageController();
int currentPage = 0;
  int currentIndex = 0;

  final List<Map<String, dynamic>> onboardingData = [
    {
       'image': 'assets/images/onboardingscreen1.jpg',
      'title': 'Begin Your\nSpiritual Journey',
      'description':
          'Explore the timeless teachings of Bhagavad Gita for a balanced and meaningful life.',
    },
    {
      'image': 'assets/images/onboardingscreen2.jpg',
      'title': 'Learn, Reflect\nand Practice',
      'description':
          'Read, Listen, Watch and Apply the wisdom of Gita in daily life.',
    },
    {
      'image': 'assets/images/onboardingscreen3.jpg',
      'title': 'Transform Your Life',
      'description':
          'Gain clarity, inner peace and the right perspective to face life challenges.',
    },
  ];

 
 

  void nextPage() {
    if (currentIndex < onboardingData.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LanguageScreen(),
        ),
      );
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: pageController,
        itemCount: onboardingData.length,
//         onPageChanged: (index) {
//   setState(() {
//     currentPage = index;
//   });
// },
onPageChanged: (index) {
  setState(() {
    currentPage = index;
    currentIndex = index;
  });
},
       
        itemBuilder: (context, index) {
       final data = onboardingData[index];
      
          return Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(data['image'], fit: BoxFit.cover,),
              Container(
                color: Colors.black.withOpacity(0.45),
              ),
             if (currentPage != onboardingData.length - 1)
  Positioned(
    top: 40,
    right: 20,
    child: GestureDetector(
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>LoginScreen(),
          ),
        );
      },
      child: Text(
        'Skip',
        style: TextStyle(
          color: AppColors.cardBackground,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ),
    

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25,),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [

                   Spacer(),
                    Text(data['title'],textAlign: TextAlign.center, style: const TextStyle(
                     fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white,height: 1.3,
                      ),),
                         SizedBox(height: 15),
                    Text(data['description'], textAlign: TextAlign.center, 
                    style: const TextStyle(  fontSize: 16, color: Colors.white, height: 1.5,
                      ),
                    ),
                          SizedBox(height: 30),
                    SmoothPageIndicator(
                      controller: pageController,
                      count: onboardingData.length,
                      effect: WormEffect(
                        activeDotColor: AppColors.button,
                        dotColor: Colors.white54,
                        dotHeight: 9,
                        dotWidth: 9,
                        spacing: 8,
                      ),
                    ),
      
                    SizedBox(height: 25),
                         CustomButton(
                           text: currentIndex == onboardingData.length - 1 ? 'Get Started' : 'Next →',
                           onPressed: nextPage,
                           fontSize: 20,
                           borderRadius: 25,
                         )
                               // SizedBox(
                    //   width: double.infinity,
                    //   height: 50,
                    //   child: ElevatedButton(
                    //     onPressed: nextPage,
                    //     style: ElevatedButton.styleFrom(backgroundColor: AppColors.button,
                    //       elevation: 3,
                    //       shape: RoundedRectangleBorder( borderRadius:BorderRadius.circular(25),
                    //       ),
                    //     ),
                    //     child: Text(
                    //       currentIndex == onboardingData.length - 1
                    //           ? 'Get Started'
                    //           : 'Next →',
                    //       style: TextStyle( fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.buttontext,
                    //       ),
                    //     ),
                    //   ),
                    // ),
      
                    //SizedBox(height: 15),
                  ]
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}


