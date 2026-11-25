
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class VideosAndTalks extends StatefulWidget {
  const VideosAndTalks({super.key});

  @override
  State<VideosAndTalks> createState() =>
      _VideosAndTalksState();
}

class _VideosAndTalksState extends State<VideosAndTalks> {

  final Color backgroundColor = const Color(0xFF180828);
  final Color cardColor = const Color(0xFF28163D);
  final Color goldColor = const Color(0xFFE9B450);
  final Color whiteColor = const Color(0xFFFFF5E5);

  int selectedCategory = 0;

  final List<String> categories = [
    'All',
    'Teachings',
    'Life Lessons',
  ];

  final List<Map<String, String>> videos = [
    {
      'title': 'Life Lessons from Bhagavad Gita',
      'author': 'Swami Mukundananda',
      'duration': '32:40',
      'image': 'assets/images/bhyoutube1.jpg',
      'category': 'Life Lessons',
      'url': 'https://www.youtube.com/watch?v=7rjWox-2s4s&list=PLnw6AeJEp1PYf2ALUwGuZLRr-vaSm3kME',
    },
    {
      'title': 'Karma Yoga - Path of Action',
      'author': 'Gita Study Series',
      'duration': '28:15',
      'image': 'assets/images/bhyoutube2.jpg',
      'category': 'Teachings',
      'url': 'https://www.youtube.com/watch?v=Vxo5lCnxOMg',
    },
    {
      'title': 'Inner Peace Through Gita',
      'author': 'Spiritual Discourse',
      'duration': '25:30',
      'image': 'assets/images/bhyoutube3.jpg',
      'category': 'Life Lessons',
      'url': 'https://www.youtube.com/watch?v=ukw0DMLwR4Y',
    },
  ];

  Future<void> openVideo(String url) async {
    final Uri videoUrl = Uri.parse(url);

    if (await canLaunchUrl(videoUrl)) {
      await launchUrl(
        videoUrl,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final filteredVideos = selectedCategory == 0
        ? videos
        : videos.where((video) {
            return video['category'] == categories[selectedCategory];
          }).toList();

    return Scaffold(
      backgroundColor:AppColors.cardBackground,

      appBar: AppBar(
        backgroundColor:AppColors.cardBackground,
        elevation: 0,
        foregroundColor:AppColors.primary,
        title: Text(
          'Gita Wisdom',
          style: TextStyle(
            color:AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'FEATURED VIDEO',
              style: TextStyle(
                color:AppColors.primary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),

             SizedBox(height: 12),
            InkWell(
              onTap: () => openVideo(videos[0]['url']!),
              borderRadius: BorderRadius.circular(18),
              child: Container(
                decoration: BoxDecoration(
                  color:AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFF68467E),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(18),
                      ),
                      child: Image.asset(
                        'assets/images/swamimukunandaimg.jpg',
                        height:230,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Discover the Wisdom \nof Bhagavad Gita',
                            style: TextStyle(
                              color:AppColors.primary,
                              fontSize:20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                           SizedBox(height: 7),
                          Text(
                            'Featured • 45:12 min',
                            style: TextStyle(
                              color:AppColors.secondary,
                              fontSize: 15,fontWeight: FontWeight.bold
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

             SizedBox(height: 25),
             CustomText(text: 'Explore Videos',fontSize: 20,color: AppColors.button,),
             SizedBox(height: 14),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  categories.length,
                  (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 9),

                      child: ChoiceChip(
                        label: Text(categories[index]),

                        selected: selectedCategory == index,

                        selectedColor: goldColor,

                        backgroundColor: cardColor,

                        labelStyle: TextStyle(
                          color: selectedCategory == index
                              ? backgroundColor
                              : whiteColor,
                          fontWeight: FontWeight.w600,
                        ),

                        side: BorderSide(
                          color:AppColors.button,
                        ),

                        onSelected: (value) {
                          setState(() {
                            selectedCategory = index;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),
            ),

           SizedBox(height: 20),
            ...filteredVideos.map((video) {
              return InkWell(
                onTap: () => openVideo(video['url']!),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(border: Border.all(color: AppColors.primary,width: 1.5),borderRadius: BorderRadius.circular(15)),
                  margin: const EdgeInsets.only(bottom: 17),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset(
                              video['image']!,
                              width: 130,
                              height: 100,
                              fit: BoxFit.fill,
                            ),
                            Icon(
                              Icons.play_circle_fill,
                              color:AppColors.button,
                              size: 35,
                            ),

                            Positioned(
                              bottom: 5,
                              right: 5,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color:AppColors.heading,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  video['duration']!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                       SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              video['title']!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color:AppColors.heading,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                          SizedBox(height: 6),

                            Text(
                              video['author']!,
                              style: TextStyle(
                                color:Colors.grey,
                                fontSize: 12,fontWeight: FontWeight.bold
                              ),
                            ),

                             SizedBox(height: 5),
                            Text(
                              'Bhagavad Gita • ${video['duration']}',
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Icon(
                        Icons.more_vert,
                        color: Colors.white70,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
