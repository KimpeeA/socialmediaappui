import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> studioItems = [
      {"user": "alex_v", "content": "Bee Eating Nectar.", "isVideo": true, "url": "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"},
      {"user": "jordan_d", "content": "Cool Painting.", "isVideo": false, "url": "https://picsum.photos/seed/jordan/600/400"},
      {"user": "sam_studio", "content": "Butterfly Starts to Fly.", "isVideo": true, "url": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
      {"user": "taylor_art", "content": "I'm in Summer Vacation.", "isVideo": false, "url": "https://picsum.photos/seed/taylor/600/400"},
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            floating: true,
            title: Text(
              "스튜디오 K",//it translation of Studio k but in Korean
              style: TextStyle(
                letterSpacing: -0.5,
                fontWeight: FontWeight.w900,
                fontSize: 22,
                color: Color(0xFF0C4A6E),
              ),
            ),
            centerTitle: true,
            backgroundColor: Color(0xFFBAE6FD),
            elevation: 0,
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final item = studioItems[index];
                return PostCard(
                  username: item['user'],
                  content: item['content'],
                  isVideo: item['isVideo'],
                  mediaUrl: item['url'],
                );
              },
              childCount: studioItems.length,
            ),
          ),
        ],
      ),
    );
  }
}