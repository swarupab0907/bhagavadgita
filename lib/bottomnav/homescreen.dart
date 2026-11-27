import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/chapters/allchapetersscreen.dart';
import 'package:bhagavadgita/chapters/allchaptersinside.dart';
import 'package:bhagavadgita/resource/booksandcommentries.dart';
import 'package:bhagavadgita/resource/resource.dart';
import 'package:bhagavadgita/resource/videosandtalks.dart';
import 'package:bhagavadgita/reusablewidgets/logowidget.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:bhagavadgita/reusablewidgets/wisdomoflife.dart';
import 'package:bhagavadgita/screens/notificationsscreen.dart';
import 'package:bhagavadgita/screens/searchscreen.dart';
import 'package:bhagavadgita/settings/aboutus.dart';
import 'package:bhagavadgita/slokas/chaptersinsideslokas1.dart';
import 'package:bhagavadgita/wisdomoflife/wisdomoflifeinsidescreen.dart';
import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:carousel_slider/carousel_slider.dart';


class HomeScreen extends StatefulWidget {
  final VoidCallback onChaptersTap;

  const HomeScreen({
    super.key,
    required this.onChaptersTap,
  });
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final CarouselSliderController carouselController =
    CarouselSliderController();
    TextEditingController  questionController=TextEditingController();
  String selectedLanguage = 'English';
  int carouselIndex=0;
  //-------------------explore chapters
   final List<Map<String, String>> chapterList = [
    {
      'number': 'Chapter 1',
      'title': 'Arjuna Vishada Yoga',
      'image': 'assets/images/chapter11.jpg',
    },
    {
      'number': 'Chapter 2',
      'title': 'Sankhya Yoga',
      'image': 'assets/images/chapter12.jpg',
    },
    {
      'number': 'Chapter 3',
      'title': 'Karma Yoga',
      'image': 'assets/images/chapters13.jpg',
    },
    {
      'number': 'Chapter 4',
      'title': 'Jnana Yoga',
      'image': 'assets/images/chapters14.jpg',
      
    },
  ];
  //------------------daily sloka
  final PageController slokaPageController = PageController(
  viewportFraction: 0.94,
);
Set<int> savedSlokas = {};
 final List<Map<String, String>> slokas = [
    {
      'chapter': 'CHAPTER 2',
      'verse': 'VERSE 20',
      'number': '2.20',
       'image1': 'assets/images/dailyslokaimg1.jpeg',
    'image2': 'assets/images/dailyslokaimg2.jpeg',

      'sloka':
          'न जायते म्रियते वा कदाचित्\nनायं भूत्वा भविता वा न भूयः ।',
      'transliteration':
          'na jāyate mriyate vā kadācin',
      'meaning':
          'ఆత్మకు జన్మ లేదు, మరణం లేదు. '
          'ఆత్మ శాశ్వతమైనది, నిత్యమైనది.',
      'lesson':
          'Your true self is eternal. Do not fear temporary changes in life.',
    },
  ];
//----------wisdom of life
// final List<Map<String, dynamic>> categories = const [
//     {
//       'title': 'Stress & Anxiety',
//       'subtitle': 'Discover peace within yourself',
//       'icon': Icons.waves,
//     },
//     {
//       'title': 'Self-Confidence',
//       'subtitle': 'Believe in your inner strength',
//       'icon': Icons.landscape,
//     },
//     {
//       'title': 'Relationships',
//       'subtitle': 'Build meaningful connections',
//       'icon': Icons.favorite_outline,
//     },
//     {
//       'title': 'Decision Making',
//       'subtitle': 'Choose your path with clarity',
//       'icon': Icons.balance,
//     },
//   ];
  //--------------------wisdom of life

final List<Map<String, dynamic>> categories1 = [

  {
    'icon': Icons.waves,
    'title': 'Stress & Anxiety',
    'subtitle': 'Discover peace within yourself',
     'image': 'assets/images/wisdomoflife1.png',

    'verses': [
      WisdomVerse(
        chapter: 'CHAPTER 2 · VERSE 14',
        sloka: 'మాత్రాస్పర్శాస్తు కౌంతేయ శీతోష్ణసుఖదుఃఖదాః।',
        meaning: 'Sensory experiences produce heat and cold, pleasure and pain.',
        message: 'Pleasure and pain are temporary. Practice patience.',
      ),

      WisdomVerse(
        chapter: 'CHAPTER 2 · VERSE 56',
        sloka: 'దుఃఖేష్వనుద్విగ్నమనాః సుఖేషు విగతస్పృహః।',
        meaning: 'One whose mind is not disturbed by sorrow is steady in wisdom.',
        message: 'Remain calm without being controlled by fear or anger.',
      ),
    ],
  },

  {
    'icon': Icons.favorite,
    'title': 'Self-Confidence',
    'subtitle': 'Believe in your inner strength',
     'image': 'assets/images/wisdomoflife2.jpeg',

    'verses': [
      WisdomVerse(
        chapter: 'CHAPTER 2 · VERSE 3',
        sloka: 'క్లైబ్యం మా స్మ గమః పార్థ నైతత్త్వయ్యుపపద్యతే।',
        meaning: 'Do not yield to weakness, O Arjuna. Give up weakness and arise.',
        message: 'Courage means rising above fear and doing what is right.',
      ),

      WisdomVerse(
        chapter: 'CHAPTER 6 · VERSE 5',
        sloka: 'ఉద్ధరేదాత్మనాత్మానం నాత్మానమవసాదయేత్।',
        meaning: 'One should uplift oneself through one’s own mind.',
        message: 'Your thoughts can strengthen you. Train your mind.',
      ),
    ],
  },


{
  'icon': Icons.people_alt_rounded,
  'title': 'Relationships',
  'subtitle': 'Build meaningful bonds with love',
   'image': 'assets/images/wisdomoflife3.jpeg',

  'verses': [
    WisdomVerse(
      chapter: 'CHAPTER 12 · VERSE 13',
      sloka: 'अद्वेष्टा सर्वभूतानां मैत्रः करुण एव च । '
          'निर्ममो निरहङ्कारः समदुःखसुखः क्षमी ॥',
      meaning: 'One who has no hatred toward any being, who is friendly and compassionate, free from possessiveness and ego, balanced in pleasure and pain, and forgiving.',
      message: 'Compassion, humility, forgiveness, and emotional balance define a noble person.',
    ),

    WisdomVerse(
      chapter: 'CHAPTER 16 · VERSE 2',
      sloka: 'अहिंसा सत्यमक्रोधस्त्यागः शान्तिरपैशुनम् । '
          'दया भूतेष्वलोलुप्त्वं मार्दवं ह्रीरचापलम् ॥',
      meaning: 'Nonviolence, truthfulness, freedom from anger, renunciation, peace, absence of fault-finding, compassion toward beings, lack of greed, gentleness, modesty, and steadiness are divine qualities.',
      message: 'Treat others with compassion, patience, truthfulness, and humility.',
    ),
  ],
},


{
  'icon': Icons.psychology_alt_rounded,
  'title': 'Decision Making',
  'subtitle': 'Choose wisely with clarity',
   'image': 'assets/images/wisdomoflife4.jpeg',

  'verses': [
    WisdomVerse(
      chapter: 'CHAPTER 2 · VERSE 47',
      sloka: 'कर्मण्येवाधिकारस्ते मा फलेषु कदाचन । '
          'मा कर्मफलहेतुर्भूर्मा ते सङ्गोऽस्त्वकर्मणि ॥',
      meaning: 'You have a right to perform your duty, but not to the fruits of your actions. Do not consider yourself the cause of the results, and do not become attached to inaction.',
      message: 'Focus on sincere effort, not anxiety about results. This is one of the most important principles of the Gita.',
    ),

    WisdomVerse(
      chapter: 'CHAPTER 2 · VERSE 50',
      sloka: 'बुद्धियुक्तो जहातीह उभे सुकृतदुष्कृते । '
          'तस्माद्योगाय युज्यस्व योगः कर्मसु कौशलम् ॥',
      meaning: 'One who is united with wisdom gives up both good and bad reactions. Therefore, dedicate yourself to yoga, which is skillfulness in action.',
      message: 'Wise action is not merely doing more; it is acting with awareness, balance, and responsibility.',
    ),
  ],
},

];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(40),
        child: AppBar(
         leadingWidth: 50,
          backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.all(5),
            child: CustomCircleContainer(
        child: Image.asset(
          'assets/images/logobh.webp',height: 100,width: 80,
          fit: BoxFit.fill,
        ),
            ),
          ),
        title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: 'BHAGAVAD',color: AppColors.button,fontSize: 20,),
            CustomText(text: 'Ananda Adhyathmika Satsung',color:AppColors.description,fontSize: 12,),
          ],
        ),actions: [
          IconButton(onPressed: (){
            Navigator.push(context,MaterialPageRoute(builder: (context)=>NotificationsScreen()));
          }, icon:Icon(Icons.notifications_none_outlined,size: 25,color: AppColors.primary,)),
          Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
        height:30,
        padding: const EdgeInsets.symmetric(horizontal:8),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color:AppColors.button,width: 2),
        ),
        child: DropdownButton<String>(
          value: selectedLanguage,
          underline:SizedBox(),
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
      ),
      body: 
          Padding(
            padding: const EdgeInsets.only(right:15,left: 15,top:10,bottom: 20),
            child: SingleChildScrollView
            (
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
             Row(
  children: [
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: 'Good Morning!',
          fontSize:20,
          color: AppColors.button,
        ),
        CustomText(
          text: 'Krishna guide your path...',
          fontSize: 15,
          color: AppColors.description,
        ),
      ],
    ),

    Container(
      child: Image.asset(
        'assets/images/homescreenbanner1.png',
        height:90,
      width:170,
        fit: BoxFit.cover,
      ),
    ),
  ],
),
                     GestureDetector(
                      onTap: () {
                        Navigator.push(context,MaterialPageRoute(builder: (context)=>SearchScreen()));
                      },
                       child: Container(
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
                     ),
              SizedBox(height: 15,),
                    CarouselSlider(
                      carouselController: carouselController,
                      options: CarouselOptions(
                height: 200,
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
                'image': 'assets/images/homescreenbanner11.jpeg',
                'quote': 'Bhagavadgita, a life \nmanual and an instant \nsolution to life problems',
                'textColor':AppColors.heading,
                'alignment': Alignment.centerRight,
              },
              {
                'image': 'assets/images/homescreenbanner12.jpeg',
                'quote': '"Believe in yourself and\n let Krishna guide you."',
                'textColor':AppColors.heading,
                'alignment': Alignment.centerRight,
              },
              {
                'image': 'assets/images/homescreenbanner13.jpeg',
                'quote': "Peace comes from within, \nnot from outside",
                'textColor':AppColors.heading,
                'alignment': Alignment.centerRight,
              },
              {
                'image': 'assets/images/homescreenbanner14.jpeg',
                'quote':"Where there is Krishna,\n there is peace.",
                'textColor':AppColors.heading,
                'alignment': Alignment.centerRight,
              },
                      ].map((item) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                      Positioned.fill(
              child: Opacity(
                opacity: 0.6,
                child: Image.asset(
                  item['image'] as String,
                  fit: BoxFit.cover,
                ),
              ),
                      ),
                      
                      Align(
              alignment: item['alignment'] as Alignment,
              child: Padding(padding: const EdgeInsets.all(20),
                child: Text(item['quote'] as String,textAlign: TextAlign.center,
                  style: TextStyle(color: item['textColor'] as Color,fontSize: 19,fontWeight: FontWeight.bold,
                 shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.4),
                offset: Offset(1, 2),
                blurRadius: 4,
              ),
            ], ),
                ),
              ),
                      ),
                      Positioned(
                  bottom: 10,
                  left: 0,
                  right: 0,
                  child: Center(
                      child: AnimatedSmoothIndicator(
              activeIndex: carouselIndex,
              count: 4,
              effect: const ExpandingDotsEffect(
                dotColor: Colors.white,
                activeDotColor:AppColors.button,
                dotHeight: 6,
                dotWidth: 8,
                spacing: 5,)))),
                  ],
                ),
              );
                      }).toList(),),

                       SizedBox(height:10,),
                      Container(
              height: 25,
              margin:EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 10,
              ),
              child: Marquee(
                text: '✨ Bhagavad Gita -Change is the law of the universe.✨',
                style:TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Color(0xFF7B2CBF),
                ),
                scrollAxis: Axis.horizontal,
                blankSpace: 50,
                velocity: 40,
                pauseAfterRound:Duration(seconds: 1),
                startPadding: 10,
              ),
                      ),
                      SizedBox(height: 10,),
Align(
  alignment: AlignmentGeometry.centerLeft,
  child: CustomText(text:"Today's Sloka",fontSize: 20,color: Colors.black,)),
SizedBox(
  height:350,
  child: Stack(
    alignment: Alignment.bottomCenter,
    children: [
      PageView.builder(
        itemCount: slokas.length * 2,
        controller: slokaPageController,
        itemBuilder: (context, index) {
          int slokaIndex = index ~/ 2;
          return slokaCard(
            sloka: slokas[slokaIndex],
            index: index,
          );
        },
      ),
      Positioned(
        bottom: 5,
        child: SmoothPageIndicator(
          controller: slokaPageController,
          count: slokas.length * 2,
          effect: WormEffect(
            dotHeight: 8,
            dotWidth: 8,
            activeDotColor:AppColors.heading,
            dotColor: Color(0xFFD8B8F0),
            spacing: 8,
          ),
        ),
      ),
    ],
  ),
),
                      SizedBox(height:10,),
                       Align(
                        alignment: AlignmentGeometry.centerLeft,
                        child: CustomText(text: 'Explore Chapters',fontSize: 20,color: AppColors.heading,)),
                       SizedBox(height: 10,),
                      Container(
    width: double.infinity,
    margin: const EdgeInsets.symmetric(horizontal:5),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(22),
      border: Border.all(
        color:AppColors.button,width: 2
      ),
    ),
    child: Column(
      children: [
        chapterGrid(chapterList),
          SizedBox(height: 20),
         GestureDetector(
          onTap: () {
            Navigator.push(context,MaterialPageRoute(builder: (context)=>ChaptersScreen(onHomeTap: () {  })));
          },
           child: Container(
            padding: EdgeInsets.all(10),
            width: double.infinity,
           height: 50,
           decoration: BoxDecoration(border: Border.all(color: AppColors.button,width: 2),
           borderRadius: BorderRadius.circular(15)),
           child: Center(child: CustomText(text: '< Explore All >',color:AppColors.primary,fontSize: 18,)),
           ),
         )
      ],
    ),
  ),
  SizedBox(height: 15,),
  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(
              child:  CustomText(text: 'Wisdom for Life',fontSize: 20,color: Colors.black,),
            ),
            TextButton(
              onPressed: () {
                Navigator.push( context, MaterialPageRoute(builder: (context) => WisdomoflifeInsideScreen(),
                  ),
                );
               },
              child:CustomText(text:'See All →',fontSize: 15,color: Colors.black, ) 
            ),
          ],
        ),
         SizedBox(height:10),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories1.length,
            itemBuilder: (context, index) {
              final category = categories1[index];
              return GestureDetector(
                 onTap: () {
    WisdomPopup.show(
      context: context,
      title: category['title'],
      verses: category['verses'],
    );
  },
                child: Container(
                  width: 270,
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color:AppColors.cardBackground, borderRadius: BorderRadius.circular(20),
                     border: Border.all(color: AppColors.primary,width: 2
                      ),
                      gradient: const LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
    colors: [
      Color(0xE6180828),
      Color(0x80180828),
      Color(0x30180828),
    ],
  ),
                      image: DecorationImage(
    image: AssetImage(category['image']),opacity: 0.4,
    fit: BoxFit.cover,),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(color: AppColors.primary,borderRadius: BorderRadius.circular(15),),
                            child: Icon(category['icon'],
                              color:AppColors.cardBackground,size: 25,
                            ),
                          ),
                          CustomText(text:'0${index + 1}',fontSize: 18,color: AppColors.button, ),
                        ],
                      ),
                      Spacer(),
                      CustomText(text: category['title'],fontSize: 22,color: AppColors.cardBackground,),
                     SizedBox(height: 7),
                     CustomText(text: category['subtitle'],fontSize: 15,color: AppColors.primary,),
                
                       SizedBox(height: 12),
                       Row(
                        children: [
                          CustomText(text: 'Explore Wisdom',fontSize: 15,color:AppColors.secondary,),
                          
                          SizedBox(width: 5),
                          Icon(Icons.arrow_forward,color: AppColors.secondary,size: 15,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    ),
                    SizedBox(height:20,),
                  Container(
              width: double.infinity,
              height: 210,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                      Positioned.fill(
              child:Opacity(
                opacity: 0.6,
                child: Image.asset(
                  'assets/images/dailyclssesrelatedimg.png',
                  fit: BoxFit.cover,
                ),
              ),
                      ),
                      Padding(
              padding: EdgeInsets.all(5),
              child: Column(
                children: [
                 Row(
  crossAxisAlignment: CrossAxisAlignment.end,
  children: [
    Container(
      padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10,),
      decoration: BoxDecoration(color: Color(0xFF0A9B58),borderRadius: BorderRadius.circular(30),),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.messenger_outline_rounded,color: Colors.white,size: 20,),
          SizedBox(width: 5),
          Text('Join',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,),
          ),
          Icon(Icons.arrow_forward,color: Colors.white,size: 18,),
        ],
      ),
    ),                      SizedBox(width: 15,),
    
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 12,vertical: 5,
                                ),
                                decoration: BoxDecoration(color: Color(0xFFFFD54F),borderRadius: BorderRadius.circular(20),),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.wifi,size: 16,color: Colors.black,),
                                    SizedBox(width: 5),
                                    Text('DAILY SATSANG',style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          
                            SizedBox(height: 8),
                            Text(
                              'Daily Bhagavad Gita\nPravachanam in Telugu',
                              style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color:AppColors.button,),),
                            SizedBox(height: 5),
                            CustomText(text:'Listen to the timeless wisdom\nof Bhagavad Gita every day.\n(Smt.P.Rama Devi)',
                            fontSize: 12,color: AppColors.primary,),
                            SizedBox(height: 10,),
                          Align(
                            alignment: AlignmentGeometry.bottomRight,
                            child: Container(
                              padding: EdgeInsets.all(5),
                             decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),border: Border.all(color:AppColors.button)),
                                child:Row(
                                  children: [
                                    Icon(Icons.mail_outline,color: AppColors.heading,),
                                    Center(child: CustomText(text:'anandasatsung9@gmail.com',color: AppColors.heading,fontSize: 12,)),
                                  ],
                                ),
                            ),
                          )
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
                      ),
                  ],
                ),
              ),
                      ),
                     SizedBox(height: 10,),
                   Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
        CustomText(text: 'Explore Resource',fontSize: 20,color: Colors.black,),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResourcesScreen(),
                ),
              );
            },
            child:CustomText(text:'View All →',fontSize: 15,color: AppColors.primary, )
          ),
        ],
      ),
    //   SizedBox(height: 5),
    //  CustomText(text: 'Discover more ways to learn Gita wisdom',color:Colors.amberAccent,fontSize: 15,),
       SizedBox(height: 10),
      Row(
        children: [
          Expanded(
            child: resourceCard(
              icon: Icons.play_circle_fill,
              title: 'Gita Videos',
              subtitle: 'Watch and learn',
              onTap: () {
                Navigator.push(context,MaterialPageRoute(builder: (context)=>VideosAndTalks()));
              },
            ),
          ),
           SizedBox(width: 12),
          Expanded(
            child: resourceCard(
              icon: Icons.menu_book,
              title: 'E-Books',
              subtitle: 'Read sacred texts',
              onTap: () {
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>BooksAndCommentries()));
                
              },
            ),
          ),
        ],
      ),
       SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: resourceCard(
              icon: Icons.headphones,
              title: 'Audio Slokas',
              subtitle: 'Listen and meditate',
              onTap: () {},
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: resourceCard(
              icon: Icons.auto_awesome,
              title: 'Life Lessons',
              subtitle: 'Apply Gita wisdom',
              onTap: () {},
            ),
          ),
        ],
      ),  
      SizedBox(height: 10,),
 CustomText(text: 'About Gita',fontSize: 20,color: Colors.black,),
      SizedBox(height: 10,),
       Container(
    height:250,
    width: double.infinity,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      image:DecorationImage(image: AssetImage('assets/images/aboutgitabg.png',),
      fit: BoxFit.cover,opacity: 0.8
      ),
    ),
    child: Stack(
      children: [
        Positioned(
           left: 15,
  right: 150,
  top:10,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Center(child: CustomText(text: 'Bhagavad Gita',color: AppColors.cardBackground,fontSize: 20,)),
               Text(
                'Bhagavad Gita is a timeless scripture that guides ustowards peace,purpose and self-realization.',
                style: TextStyle(color:AppColors.heading,fontSize:18,fontWeight: FontWeight.bold, ),),
               SizedBox(height:15),
              InkWell(
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context) =>AboutScreen(),),
                  );
                 },
                borderRadius: BorderRadius.circular(25),
                child: Container(
                  padding:EdgeInsets.all(7),
                  decoration: BoxDecoration(
                color:AppColors.heading,
                    borderRadius: BorderRadius.circular(25),border: Border.all( color:goldColor,width: 2
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomText(text: 'Know More',fontSize: 15,color: AppColors.cardBackground,),
                      SizedBox(width: 8),
                      Icon( Icons.arrow_forward,size: 15,color: whiteColor,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
                      ],),
            ),
          ),

         //-------------Floating action button---------------------//

floatingActionButton: Container(
  height: 50,
  width: 100,
  padding: EdgeInsets.all(5),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(20),border: Border.all(color:AppColors.secondary,width: 2),
    boxShadow: [
      BoxShadow(
        color: goldColor.withOpacity(0.4),
        blurRadius: 15,
        spreadRadius: 3,
      ),
   ],
   color:AppColors.primary
  ),
  child: FloatingActionButton(
    backgroundColor: Colors.transparent,
    elevation: 0,
    onPressed: () {
     showGitaPopup();
    },
    child: Row(
      children: [
        Icon(Icons.auto_awesome,color: Colors.white,size: 20,),
        SizedBox(width: 5,),
        CustomText(text:'Ask Gita',color:Colors.white,fontSize: 15,),
      ],
    )
  ),
),
    );
  }
@override
void dispose() {
  questionController.dispose();
  super.dispose();
}
//***************************************************REUSABLE WIDGETS**********************************
  //----------------------------explore chapters section ---------------------------
// CHAPTER GRID REUSABLE WIDGET
Widget chapterGrid(List<Map<String, String>> chapterList) {
  return GridView.builder(
    shrinkWrap: true,
    physics:NeverScrollableScrollPhysics(),
    itemCount: chapterList.length,
    gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 14,
      childAspectRatio: 1.25,
    ),
    itemBuilder: (context, index) {
      final chapter = chapterList[index];
      return chapterCard(
        number: chapter['number']!,
        title: chapter['title']!,
        image: chapter['image']!,
        onTap: () {
          // Chapter navigation
        if (index == 0) {
            Navigator.push(context, MaterialPageRoute(
                builder: (context) =>AllChptersInsideScreen(chapterNumber: 1, chapterName:'Arjuna Vishada Yoga', totalSlokas:47),
              ),
            );}
            else if (index == 1) {
            Navigator.push(context,MaterialPageRoute( builder: (context) =>AllChptersInsideScreen(chapterNumber: 1,chapterName: 'Arjuna Vishada Yoga',
      totalSlokas: 47,
    ),
  ),
);}
else if(index == 2){
  Navigator.push(context,MaterialPageRoute( builder: (context) =>AllChptersInsideScreen( chapterNumber: 3,
      chapterName: 'Karma Yoga',
      totalSlokas: 43, ),
  ),
);
}
else if(index == 3){
   Navigator.push(context,MaterialPageRoute( builder: (context) =>AllChptersInsideScreen(  chapterNumber: 4,
      chapterName: 'Jnana Karma Sanyasa Yoga',
      totalSlokas: 42, ),
  ),
);
}
        },
      );
    },
  );
}
// -----chapters container

Widget chapterCard({
  required String number,
  required String title,
  required String image,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16),
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color:Colors.grey,width: 1.5
        ),
        image: DecorationImage(
          image: AssetImage(image),opacity: 0.6,
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        alignment: Alignment.bottomCenter,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),
                color: AppColors.description),
                child: Text(
                  number,
                  style:TextStyle(
                    color:Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            SizedBox(height: 3),

              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:TextStyle(
                  color:Colors.black,
                  //Color(0xFFFFD76A),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
//-----------------------floating action button problemcard


void showGitaPopup() {
  showDialog(
    context: context,
    builder: (dialogContext) {
      return Dialog(
        backgroundColor:Colors.white,
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 20,
        ),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.88,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            border: Border.all( color:goldColor,width:2,),),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // Positioned.fill(
              //   child: Image.asset('assets/images/bhagavatgita10.webp',fit: BoxFit.cover,),),
              Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(dialogContext);
                      },
                      icon:Icon(Icons.close,color:AppColors.primary,size: 25,
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                      ),
                      child: Column(
                        children: [
                           SizedBox(height: 5),
                           Text(
                            '✦  YOUR LIFE MANUAL  ✦',
                            style: TextStyle(color:AppColors.button,
                            fontSize: 18,letterSpacing: 2,fontWeight: FontWeight.bold,
                            ),
                          ),
                         SizedBox(height: 15),
                         Text(
                            'Ask the Gita',
                            textAlign: TextAlign.center,
                            style: TextStyle(color:AppColors.heading,fontSize: 30,fontWeight: FontWeight.bold,
                              fontFamily: 'serif',
                            ),
                          ),
                         SizedBox(height: 12),
                          Text(
                            'Tell the Gita what is troubling you, '
                            'in your own words. Find wisdom and '
                            'guidance for your life.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color:AppColors.primary,
                              fontSize: 13,fontWeight: FontWeight.bold,
                              height: 1.6,
                            ),
                          ),

                           SizedBox(height: 25),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color:AppColors.cardBackground,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color:AppColors.primary,width: 1.5
                              ),
                            ),

                            child: Column(
                              children: [
                                TextField(
                                  controller: questionController,
                                  minLines: 2,
                                  maxLines: 3,
                                  style: TextStyle(color:AppColors.primary,fontSize: 15,
                                  ),
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    hintText:'What is troubling you today?',
                                    hintStyle: TextStyle(color:AppColors.primary,fontWeight: FontWeight.bold),
                                    prefixIcon: Icon(Icons.help_outline,color:AppColors.primary,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  height: 45,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      if (questionController.text
                                          .trim()
                                          .isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Please enter your question',
                                            ),
                                          ),
                                        );
                                        return;
                                      }

                                      // Answer screen navigation
                                      // can be added here.

                                      Navigator.pop(dialogContext);
                                    },

                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:AppColors.button,
                                      foregroundColor:AppColors.heading,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(15),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Find the Answer',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,color:AppColors.heading,
                                            fontSize: 15,
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Icon(Icons.arrow_forward,size:20,color: AppColors.primary,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                      SizedBox(height: 25),
                          const Text(
                            'PEOPLE OFTEN ASK',
                            style: TextStyle(
                              color:AppColors.heading,
                              fontSize:15,
                              letterSpacing: 2,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                           SizedBox(height: 15),
                          Wrap(
                            spacing: 8,
                            runSpacing: 10,
                            alignment: WrapAlignment.center,
                            children: [
                              'How do I control my anger?',
                              'I am afraid of failing',
                              'I feel lonely',
                              'I cannot decide what to do',
                            ].map((question) {
                              return InkWell(
                                borderRadius:
                                    BorderRadius.circular(20),
                                onTap: () {
                                  questionController.text = question;
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),

                                  decoration: BoxDecoration(
                                    color: AppColors.cardBackground,
                                    borderRadius:
                                        BorderRadius.circular(20),
                                    border: Border.all(
                                      color:AppColors.primary,width: 1.5
                                    ),
                                  ),
                                  child: Text(
                                    question,
                                    style: const TextStyle(
                                      color:AppColors.heading,
                                      fontSize: 12,fontWeight: FontWeight.bold
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),

                   SizedBox(height: 30),
                           Text(
                            '✦ EVERY PROBLEM HAS A VERSE ✦',
                            style: TextStyle(
                              color:AppColors.heading,
                              fontSize: 15,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                           SizedBox(height: 12),

                           Text(
                            'Browse by Problem',
                            textAlign: TextAlign.center,
                            style: TextStyle(color:AppColors.button,
                              fontSize: 25,fontWeight: FontWeight.bold,fontFamily: 'serif',
                            ),
                          ),

                     SizedBox(height: 18),
                          GridView.count(
                            shrinkWrap: true,
                            physics:
                                const NeverScrollableScrollPhysics(),
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 2.5,
                            children: [
                              _gitaProblemCard(
                                Icons.favorite_border,
                                'Relationships',
                              ),
                              _gitaProblemCard(
                                Icons.psychology_outlined,
                                'Stress & Anxiety',
                              ),
                              _gitaProblemCard(
                                Icons.work_outline,
                                'Career & Goals',
                              ),
                              _gitaProblemCard(
                                Icons.self_improvement,
                                'Inner Peace',
                              ),
                            ],
                          ),

                       SizedBox(height: 25),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}



Widget _gitaProblemCard(IconData icon, String title) {
  return InkWell(
    onTap: () {
      questionController.text = title;
    },

    borderRadius: BorderRadius.circular(14),

    child: Container(
      padding: const EdgeInsets.all(8),

      decoration: BoxDecoration(
        color:AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color:goldColor,width: 1.5
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color:AppColors.primary,size:25,
          ),
           SizedBox(width: 6),
          Flexible(
            child: Text(
              title, textAlign: TextAlign.center,
               style:TextStyle(color:AppColors.heading,fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
//--------------------------------- daily slokas
Widget slokaCard({
  required Map<String, String> sloka,
  required int index,
}) {
  int slokaIndex = index ~/ 2;
  bool isSaved = savedSlokas.contains(slokaIndex);
  return Container(
    margin: const EdgeInsets.all(5),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
     gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
               Color(0x99C9A9E8),
          Color(0xAA9870BD),
          Color(0x99F0D49B),
  
            ],
          ),

    ),
    clipBehavior: Clip.antiAlias,
    child: Stack(
      children: [
        Positioned.fill(
          child:Opacity(
            opacity: 0.2,
            child: Image.asset(
                index.isEven
                   ? sloka['image1'] ?? 'assets/images/dailyslokaimg1.jpeg'
                   : sloka['image2'] ?? 'assets/images/dailyslokaimg2.jpeg',
                fit: BoxFit.cover,
            ),
          ),
        ),

        // ------page 1
        if (index.isEven)
          Padding(
            padding: EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${sloka['chapter']} • ${sloka['verse']}',
                style: TextStyle(color:AppColors.button, fontSize: 15, fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                Center(
                  child: Text(sloka['sloka']!,textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.heading,fontSize: 23,
                      fontWeight: FontWeight.bold,height: 1.8,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Center(
                  child: Text(sloka['transliteration']!,textAlign: TextAlign.center,style: TextStyle(
                      color:AppColors.description,fontSize: 15,fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                Spacer(),
                Center(
                  child:
                  ElevatedButton(
                    style: OutlinedButton.styleFrom(side: BorderSide(color:Colors.amberAccent,),backgroundColor: AppColors.primary,
                    foregroundColor:AppColors.cardBackground,),
                    onPressed:(){
                     showSlokaDetails(sloka);
                  }, child:CustomText(text: 'Read Full Sloka',color: AppColors.cardBackground,fontSize: 15,))
                ),
                SizedBox(height: 8),
                Center(
                  child: TextButton.icon(
                    onPressed: () {
                      setState(() {
                        if (isSaved) {
                          savedSlokas.remove(slokaIndex);
                        } else {
                          savedSlokas.add(slokaIndex);
                        }
                      });
                    },
                    icon: Icon( isSaved
                          ? Icons.favorite
                          : Icons.favorite_border,color:AppColors.primary,size: 20,
                    ),
                    label: Text(isSaved
                          ? 'Saved to My Wisdom'
                          : 'Save to My Wisdom',style: TextStyle(color:AppColors.primary,
                          fontSize: 15,fontWeight: FontWeight.bold),),),),
              ],
            ),
          ),
        if (index.isOdd)
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Text('UNDERSTAND THE SLOKA',
                    style: TextStyle(color:AppColors.button,
                    fontSize:15,fontWeight: FontWeight.bold,letterSpacing: 1.5,),),
                ),

                SizedBox(height: 25),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),border: Border.all(color:AppColors.secondary,),),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.auto_awesome,color:AppColors.primary,size: 18,),
                          SizedBox(width: 7),
                          Text('MEANING (TELUGU)',style: TextStyle(color:AppColors.primary, fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(
                        sloka['meaning']!,style: TextStyle(color:AppColors.cardBackground,fontSize: 15, height: 1.8,fontWeight: FontWeight.bold),),
                    ],
                  ),
                ),
                SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),border: Border.all(color:AppColors.secondary,),),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.lightbulb_outline,
                            color:AppColors.primary,
                          ),
                          SizedBox(width: 7),
                          Text('LIFE LESSON',style: TextStyle(color:AppColors.primary,fontSize: 13,fontWeight: FontWeight.bold,),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(sloka['lesson']!,style: TextStyle(color:AppColors.cardBackground,
                      fontSize: 14,height: 1.7,fontWeight: FontWeight.bold),),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}


//**********
//readsloka popup

void showSlokaDetails(Map<String, String> sloka) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        backgroundColor: AppColors.cardBackground,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${sloka['chapter']} • ${sloka['verse']}',
                style: TextStyle(color:AppColors.button,fontWeight: FontWeight.bold,),),
             SizedBox(height: 20),
              Text(sloka['sloka']!,textAlign: TextAlign.center,style:TextStyle(color:AppColors.heading,fontSize: 22,
                  height: 1.8,fontWeight: FontWeight.bold),),
              SizedBox(height: 15),
              Text(sloka['meaning']!,textAlign: TextAlign.center,style: const TextStyle(color:AppColors.primary,
                  fontSize: 14,height: 1.6, ),),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child:Text('Close',style: TextStyle(color:AppColors.heading,fontSize: 15,fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
//---------------------------------explore resource 
//resourse card
Widget resourceCard({
  required IconData icon,
  required String title,
  required String subtitle,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(18),
    child: Container(
      height: 145,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        //color: cardColor,
        borderRadius: BorderRadius.circular(18),border: Border.all(color: goldColor.withOpacity(0.3),width: 2),),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height:50,
            width:50,
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(color: AppColors.description,borderRadius: BorderRadius.circular(35)),
            child: Icon(icon, color:AppColors.cardBackground, size: 32,
            ),
          ),
           SizedBox(height: 12),
          CustomText(text:title,fontSize: 15,color: AppColors.button,),
          SizedBox(height: 5),
         CustomText(text: subtitle,fontSize: 12,color: AppColors.description,)
        ],
      ),
    ),
  );
}

}