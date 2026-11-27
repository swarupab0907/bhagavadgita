import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/bottomnav/homescreen.dart';
import 'package:bhagavadgita/bottomnav/mainscreen.dart';
import 'package:bhagavadgita/chapters/allchaptersinside.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class ChaptersScreen extends StatefulWidget {
   final VoidCallback onHomeTap;

  const ChaptersScreen({
    super.key,
    required this.onHomeTap,
  });
  @override
  State<ChaptersScreen> createState() => _ChaptersScreenState();
}

class _ChaptersScreenState extends State<ChaptersScreen> {
   int selectedIndex = 0;
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> chapters = [
    {'number': 1, 'title': 'Arjuna Vishada Yoga', 'icon': Icons.self_improvement, 'color': Color(0xFFFFD7A8),
    //'image':'assets/images/chapter11.jpg'
    },
    {'number': 2, 'title': 'Sankhya Yoga', 'icon': Icons.local_florist, 'color': Color(0xFFFFC7E8),
    //'image':'assets/images/chapter12.jpg'
    },
    {'number': 3, 'title': 'Karma Yoga', 'icon': Icons.spa, 'color': Color(0xFFFFD89A),
    //'image':'assets/images/chapters13.jpg'
    },
    {'number': 4, 'title': 'Jnana Karma Yoga', 'icon': Icons.menu_book, 'color': Color(0xFFD8B88A,),
    //'image':'assets/images/chapters14.jpg'
    },
    // {'number': 5, 'title': 'Karma Sanyasa Yoga', 'icon': Icons.self_improvement, 'color': Color(0xFFE7C5FF)},
    // {'number': 6, 'title': 'Dhyana Yoga', 'icon': Icons.spa, 'color': Color(0xFFD9C4FF)},
    // {'number': 7, 'title': 'Jnana Vijnana Yoga', 'icon': Icons.public, 'color': Color(0xFFB9C8FF)},
    // {'number': 8, 'title': 'Akshara Brahma Yoga', 'icon': Icons.wb_sunny, 'color': Color(0xFFFFD56A)},
    // {'number': 9, 'title': 'Raja Vidya Yoga', 'icon': Icons.temple_hindu, 'color': Color(0xFFFFD88A)},
    // {'number': 10, 'title': 'Vibhuti Yoga', 'icon': Icons.auto_awesome, 'color': Color(0xFFFFB76B)},
    // {'number': 11, 'title': 'Vishwarupa Darshana', 'icon': Icons.brightness_7, 'color': Color(0xFFFFD080)},
    // {'number': 12, 'title': 'Bhakti Yoga', 'icon': Icons.favorite, 'color': Color(0xFFFFA9C9)},
    // {'number': 13, 'title': 'Kshetra Kshetrajna', 'icon': Icons.park, 'color': Color(0xFFB9D9A3)},
    // {'number': 14, 'title': 'Gunatraya Vibhaga', 'icon': Icons.balance, 'color': Color(0xFFFFD99B)},
    // {'number': 15, 'title': 'Purushottama Yoga', 'icon': Icons.nature, 'color': Color(0xFFB8D89A)},
    // {'number': 16, 'title': 'Daivasura Sampad', 'icon': Icons.wb_twilight, 'color': Color(0xFFFFC58A)},
    // {'number': 17, 'title': 'Shraddhatraya Vibhaga', 'icon': Icons.local_fire_department, 'color': Color(0xFFFFD08A)},
    // {'number': 18, 'title': 'Moksha Sanyasa Yoga', 'icon': Icons.local_florist, 'color': Color(0xFFFFC5E8)},
  ];



  List<Map<String, dynamic>> get filteredChapters {
    if (searchController.text.isEmpty) {
      return chapters;
    }
    return chapters.where((chapter) {
      return chapter['title']
          .toString()
          .toLowerCase()
          .contains(searchController.text.toLowerCase());
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,
      body: SingleChildScrollView(
        child: Column(
          children: [
            headerSection(
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                SizedBox(height: 15),
                  searchBar(),
                   SizedBox(height: 20),
                  journeyCard(),
                   SizedBox(height:15),
                  chapterHeading(),
                  SizedBox(height:5),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredChapters.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.75,
                    ),
                    itemBuilder: (context, index) {
                      final chapter = filteredChapters[index];
                      return chapterCard(
                        number: chapter['number'],
                        title: chapter['title'],
                        icon: chapter['icon'],
                        color: chapter['color'],
                       // image: chapter['image'],
                      );
                    },
                  ),
                   SizedBox(height: 15),
                  quoteCard(),
                   SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // HEADER SECTION
  Widget headerSection() {
    return Container(
      width: double.infinity,
      height: 260,
      decoration: BoxDecoration(
          image: DecorationImage(
      image: AssetImage('assets/images/bagavatgita14.jpg'),
      fit: BoxFit.cover,opacity: 0.6,
      colorFilter: ColorFilter.mode(
        Colors.black.withOpacity(0.3),
        BlendMode.darken,
      ),
    ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 10,
            top: 20,
            child: IconButton(
  onPressed:(){
Navigator.push(context, MaterialPageRoute(builder: (context)=>MainScreen()));
  },
  icon: const Icon(Icons.arrow_back,color: Colors.black,),
            )),
          Positioned(
            left: 90,
            right: 20,
            top: 55,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
    Opacity(
      opacity: 0.8,
      child: CustomText(text: 'Explore\nBhagavad Gita\n',fontSize: 30,color:AppColors.heading)),
    CustomText(text: '18 Chapters of Divine Wisdom',fontSize:18,color:Colors.amber,),
                
              ],
            ),
          ),
        ],
      ),
    );
  }

  // SEARCH BAR
  Widget searchBar() {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color:AppColors.button,
          width:2,
        ),
      ),

      child: TextField(
        controller: searchController,

        onChanged: (value) {
          setState(() {});
        },

        decoration: InputDecoration(
          border: InputBorder.none,

          hintText: 'Search chapter...',
          hintStyle: const TextStyle(
            color: Colors.grey,
          ),

          prefixIcon: const Icon(
            Icons.search,
            color: Color(0xFF4B1D73),
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 15,
          ),
        ),
      ),
    );
  }

  // JOURNEY CARD
  Widget journeyCard() {
    return Container(
      height: 300,
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
          image: DecorationImage(
      image: AssetImage('assets/images/allchaptersback.jpeg'),
      fit: BoxFit.cover,opacity: 0.6,
      colorFilter: ColorFilter.mode(
        Colors.black.withOpacity(0.3),
        BlendMode.darken,
      ),
    ),

        borderRadius: BorderRadius.circular(25),

        boxShadow: [
          BoxShadow(
            color:  Color(0xFF8E44AD).withOpacity(0.2),
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.menu_book_rounded,color:AppColors.heading,
                    size: 25,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'YOUR SPIRITUAL JOURNEY',
                    style: TextStyle(
                      color:Colors.amberAccent,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12),
               Text(
                'Begin your journey\nof wisdom',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.3,
                ),
              ),

              SizedBox(height: 18),

              ClipRRect(
                borderRadius: BorderRadius.circular(20),

                child:LinearProgressIndicator(
                  value: 0,
                  minHeight: 7,
                  backgroundColor:AppColors.description,
                  color: Colors.amber,
                  valueColor: AlwaysStoppedAnimation(
                    Color(0xFFFFD54F),
                  ),
                ),
              ),

               SizedBox(height: 8),

             Text(
                '0 of 18 chapters completed',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  //-------------------------------- CHAPTER HEADING
  Widget chapterHeading() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 2,
            color: Color(0xFFD49A20),
          ),
        ),
        SizedBox(width: 8),
         Text(
          'All Chapters',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4B1D73),
            fontFamily: 'serif',
          ),
        ),
         SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 2,
            color:  Color(0xFFD49A20),
          ),
        ),
      ],
    );
  }

  //------------------------- CHAPTER CARD
  Widget chapterCard({
    required int number,
    required String title,
    required IconData icon,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, 
        MaterialPageRoute(builder:
         (context)=>AllChptersInsideScreen(chapterNumber:1, chapterName:'Arjuna Vishada Yoga', totalSlokas:47)));
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
     Color(0xFFFFFFFF),
  Color(0xFFFFF5EC),
  Color(0xFFFCE8D9),
  ],
),
    //      image: DecorationImage(
    //   image: AssetImage(image),
    //   fit: BoxFit.cover,opacity: 0.6,
    //   colorFilter: ColorFilter.mode(
    //     Colors.black.withOpacity(0.3),
    //     BlendMode.darken,
    //   ),
    // ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color:AppColors.secondary,
            width: 1.5,
          ),
      
          boxShadow: [
            BoxShadow(
              color: Colors.purple.withOpacity(0.08),
              blurRadius: 6,
             // offset: const Offset(0, 3),
            ),
          ],
        ),
      
        child: Row(
          children: [
            Expanded(
              flex: 6,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 8,
                ),
      
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color:AppColors.button,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Chapter $number',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style:TextStyle(
                        color:AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Container(
                width: 25,
                height: 25,
                decoration: const BoxDecoration(
                  color:Color.fromARGB(255, 244, 229, 242),
                  shape: BoxShape.circle,
                ),
      
                child:Icon(
                  Icons.chevron_right,
                  color:AppColors.primary,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //--------- QUOTE CARD
  Widget quoteCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        // gradient: const LinearGradient(
        //   colors: [
        //     Color(0xFFFFF0D9),
        //     Color(0xFFFFE8D5),
        //   ],
        // ),
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.secondary)
      ),
      child: Column(
        children: [
          Text(
            '“',
            style: TextStyle(
              fontSize: 40,
              color: Color(0xFFD49A20),
              height: 0.5,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'The Bhagavad Gita is a guide to life, '
            'a path to peace and wisdom.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color:AppColors.cardBackground,
              fontSize: 16,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            '— Bhagavad Gita',
            style: TextStyle(
              color: Color(0xFFD49A20),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}