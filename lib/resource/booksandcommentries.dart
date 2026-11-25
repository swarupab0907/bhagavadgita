
import 'package:bhagavadgita/appcolors/colors.dart';
import 'package:flutter/material.dart';

class BooksAndCommentries extends StatelessWidget {
  const BooksAndCommentries({super.key});

  final List<Map<String, String>> books = const [
    {
      'title': 'Bhagavad Gita As It Is',
      'author': 'A.C. Bhaktivedanta Swami Prabhupada',
      'description':
          'Verse-by-verse translation with traditional Vaishnava commentary.',
    },
    {
      'title': 'The Holy Geeta',
      'author': 'Swami Chinmayananda',
      'description':
          'Clear commentary connecting Gita wisdom to everyday life.',
    },
    {
      'title': 'The Bhagavad Gita',
      'author': 'Eknath Easwaran',
      'description':
          'Accessible translation with chapter introductions for beginners.',
    },
    {
      'title': 'God Talks with Arjuna',
      'author': 'Paramahansa Yogananda',
      'description':
          'In-depth spiritual commentary from a yogic perspective.',
    },
    {
      'title': 'Bhagavad Gita',
      'author': 'Swami Sivananda',
      'description':
          'Sanskrit text with English translation and practical notes.',
    },
    {
      'title': 'The Bhagavad Gita According to Gandhi',
      'author': 'Mahatma Gandhi',
      'description':
          'Reflections on dharma, non-violence, and selfless action.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.cardBackground,

      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        foregroundColor:AppColors.primary,
        title: const Text(
          'Reference Books',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

             Text(
              'Trusted translations and commentaries of the Bhagavad Gita.',
              style: TextStyle(
                color:AppColors.heading,
                fontSize:18,fontWeight: FontWeight.bold
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 13),
                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color:AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color:AppColors.primary,width: 2
                      ),
                    ),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 48,
                          width: 48,
                          decoration: BoxDecoration(
                            color:AppColors.primary,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color:AppColors.secondary,
                            ),
                          ),

                          child: const Icon(
                            Icons.menu_book_rounded,
                            color:AppColors.cardBackground,
                            size: 25,
                          ),
                        ),
                         SizedBox(width: 13),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                book['title']!,
                                style: const TextStyle(
                                  color:AppColors.button,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                           SizedBox(height: 6),

                              Text(
                                book['author']!,
                                style:TextStyle(color:AppColors.heading,fontSize: 15,
 ),
                              ),
                               SizedBox(height: 8),
                              Text(
                                book['description']!,
                                style:TextStyle(color:Colors.grey,fontSize: 12,height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      Icon(Icons.open_in_new,color:AppColors.primary,size: 18,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
