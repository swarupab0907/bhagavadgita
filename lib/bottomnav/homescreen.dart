import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/logowidget.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CarouselSliderController carouselController =
    CarouselSliderController();
  String selectedLanguage = 'English';
  int carouselIndex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth:50,
          backgroundColor:AppColors.cardBackground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
        leading: Padding(
        padding: const EdgeInsets.all(5),
        child: CustomCircleContainer(
          child: Image.asset(
            'assets/images/logobh.webp',
            fit: BoxFit.cover,
          ),
        ),
      ),title: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: 'BHAGAVAD',color: AppColors.button,fontSize: 20,),
          CustomText(text: 'Ananda Adhyathmika Satsung',color:AppColors.description,fontSize: 12,),
        ],
      ),actions: [
        IconButton(onPressed: (){}, icon:Icon(Icons.notifications_none_outlined,size: 35,color: AppColors.primary,)),

        Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal:8),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color:AppColors.button,width: 2),
      ),
      child: DropdownButton<String>(
        value: selectedLanguage,
        underline: const SizedBox(),
        items: const [
          DropdownMenuItem(
            value: 'English',
            child: Text('English'),
          ),
          DropdownMenuItem(
            value: 'తెలుగు',
            child: Text('తెలుగు'),
          ),
          DropdownMenuItem(
            value: 'हिंदी',
            child: Text('हिंदी'),
          ),
          DropdownMenuItem(
            value: 'संस्कृतम्',
            child: Text('संस्कृतम्'),
          ),
        ],
        onChanged: (value) {
          setState(() {
            selectedLanguage = value!;
          });
        },
      ),
    ),
  ],
),
        ],
      ),
      body:Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
            SizedBox(height: 10,),
                 Container(
            height: 50,
            decoration: BoxDecoration( border: Border.all(color:AppColors.button, width: 2, ),borderRadius: BorderRadius.circular(15),),
            child: Row(
        children: [
          SizedBox(width: 12),
          Expanded(
            flex: 1,
            child: Icon(Icons.search,color: Colors.grey,size: 30,
            ),
          ),
         SizedBox(width: 10),
             Expanded(
              flex: 5,
              child: Text("Search Sloka's",style: TextStyle( color: Colors.grey, fontSize: 18,),)),])),
          SizedBox(height: 10,),
                CarouselSlider(
                  carouselController: carouselController,
                  options: CarouselOptions(
            height: 150,
            autoPlay: true,
            autoPlayInterval:  Duration(seconds: 3),
            autoPlayAnimationDuration: Duration(milliseconds: 700),
            autoPlayCurve: Curves.easeInOut,
            enlargeCenterPage: false,
            viewportFraction: 1.0,
            
            onPageChanged: (index, reason) {
              setState(() {
                
                 carouselIndex = index;
              });
            },
                  ),
            
                 items: [
  {
    'image': 'assets/images/homescreenbanner2.jpg',
    'quote': 'Bhagavadgita, a life \nmanual and an instant \nsolution to life problems',
    'textColor':Colors.black87,
    'alignment': Alignment.topRight,
  },
  {
    'image': 'assets/images/homescreenbanner8.jpg',
    'quote': '"Believe in yourself and\n let Krishna guide you."',
    'textColor':Colors.white70,
    'alignment': Alignment.bottomRight,
  },
  {
    'image': 'assets/images/homescreenbanner4.webp',
    'quote': 'Peace begins within you.',
    'textColor': Colors.black,
    'alignment': Alignment.bottomCenter,
  },
  {
    'image': 'assets/images/onboardingscreen2.webp',
    'quote': 'Do your duty with devotion.',
    'textColor': Colors.white,
    'alignment': Alignment.centerRight,
  },
].map((item) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            item['image'] as String,
            fit: BoxFit.cover,
          ),
        ),

        Align(
          alignment: item['alignment'] as Alignment,
          child: Padding(padding: const EdgeInsets.all(20),
            child: Text(item['quote'] as String,textAlign: TextAlign.center,
              style: TextStyle(color: item['textColor'] as Color,fontSize: 18,fontWeight: FontWeight.bold,
              shadows: const [
              Shadow(color: Colors.black54,blurRadius: 5,offset: Offset(1, 2), ),
               ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}).toList(),),


            
                 SizedBox(height: 10),
            
                Align(
                  alignment: AlignmentGeometry.center,
                  child: AnimatedSmoothIndicator(
                    activeIndex: carouselIndex,
                    count: 4,
                    effect: const ExpandingDotsEffect(
                            dotColor: Colors.grey,
                            activeDotColor: AppColors.button,
                            dotHeight: 6,
                            dotWidth: 8,
                            spacing: 5,
                    ),
                  ),
                ),
                SizedBox(height: 20,),
              Container(
  width: double.infinity,
  height: 200,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(20),
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: Stack(
      children: [

        // Background Image
        Positioned.fill(
          child: Image.asset(
            'assets/images/backgrounimg1.jpg',
            fit: BoxFit.cover,
          ),
        ),

        // Image paina dark overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF3A1059).withOpacity(0.95),
                  Color(0xFF3A1059).withOpacity(0.6),
                  Colors.transparent,
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
        ),

        // Text and Button
        Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [

              // Left Side Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    // Daily Satsang Badge
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFFFD54F),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.wifi,
                            size: 16,
                            color: Colors.black,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'DAILY SATSANG',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 8),

                    // Title
                    Text(
                      'Daily Bhagavad Gita\nPravachanam in Telugu',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 5),

                    // Description
                    Text(
                      'Listen to the timeless wisdom of the Bhagavad Gita every day.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 10),

              // WhatsApp Button
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFF0A9B58),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.call,
                      color: Colors.white,
                      size: 20,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Join',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
)
        ],),
      ) ,
    );
  }
 }