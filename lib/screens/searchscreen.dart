import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:bhagavadgita/reusablewidgets/textwidget.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  final TextEditingController searchController =
      TextEditingController();

  final List<String> popularTopics = [
    'Karma',
    'Peace',
    'Dharma',
    'Devotion',
    'Life',
    'Krishna',
  ];

  final List<String> chapters = [
    'Bhagavad Gita Chapter 1',
    'Bhagavad Gita Chapter 2',
    'Bhagavad Gita Chapter 3',
    // 'Bhagavad Gita Chapter 4',
    // 'Bhagavad Gita Chapter 5',
    // 'Bhagavad Gita Chapter 6',
  ];

  List<String> filteredChapters = [];

  @override
  void initState() {
    super.initState();
    filteredChapters = chapters;
  }

  void searchItems(String value) {
    setState(() {
      filteredChapters = chapters
          .where((chapter) =>
              chapter.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,

      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon:Icon(
            Icons.arrow_back,
            color:Colors.black,
          ),
        ),
        title: CustomText(text: 'Search',color: Colors.black,fontSize:20 ,)
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color:AppColors.button,width: 2
                ),
              ),

              child: TextField(
                controller: searchController,
                onChanged: searchItems,
                style: TextStyle(
                  color:AppColors.primary,
                ),
                decoration: InputDecoration(
                  hintText: 'Search slokas, chapters...',
                  hintStyle: TextStyle(
                    color:Colors.grey
                  ),

                  prefixIcon:Icon(
                    Icons.search,
                    color:Colors.grey
                  ),

                  suffixIcon: IconButton(
                    icon:Icon(
                      Icons.close,
                      color:Colors.black
                    ),
                    onPressed: () {
                      searchController.clear();
                      searchItems('');
                    },
                  ),

                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 18,
                  ),
                ),
              ),
            ),

            SizedBox(height: 30),
            CustomText(text: 'Popular Topics',fontSize: 18,color:Colors.black,),
             SizedBox(height: 15),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: popularTopics.map((topic) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color:Colors.grey,width: 1.5,
                    ),
                  ),

                  child: InkWell(
                    borderRadius: BorderRadius.circular(30),
                    onTap: () {
                      searchController.text = topic;
                      searchItems(topic);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),

                      child:CustomText(text: topic,color:AppColors.heading,fontSize: 15,)
                    ),
                  ),
                );
              }).toList(),
            ),
             SizedBox(height: 30),
            CustomText(text: 'Explore Chapters',fontSize: 18,color: Colors.black,),
             SizedBox(height: 15),
            ...filteredChapters.map((chapter) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(border: Border.all(color: Colors.grey,width: 1.5),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      color:Color.fromARGB(255, 237, 221, 234),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child:Icon(Icons.menu_book_rounded,color:AppColors.heading
                    ),
                  ),
                  title:CustomText(text: chapter,color: AppColors.heading,),
                  trailing:Icon(
                    Icons.arrow_forward_ios,
                    color:AppColors.heading,
                    size: 16,
                  ),
                  onTap: () {
                    // Chapter screens
                  },
                ),
              );
            }),

            if (filteredChapters.isEmpty)
               Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CustomText(text: 'No result found',color: AppColors.primary,fontSize: 15,)
                ),
              ),
          ],
        ),
      ),
    );
  }
}