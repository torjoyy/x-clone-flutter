import 'package:X/core/theme/app_colors.dart';
import 'package:X/core/widgets/post_card.dart';
import 'package:X/models/post_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

class Feedpage extends StatefulWidget {
  const Feedpage({super.key});

  @override
  State<Feedpage> createState() => _FeedpageState();
}

class _FeedpageState extends State<Feedpage> {

  final List<PostModel> _posts=[

    PostModel(
      avatarUrl: 'assets/katya.jpg',
      name: 'Katya N.',
      isVerified: false,
      username: '@ktnr23',
      time: '1d',
      text: "some of this year's app icons [3]\n\nLet's make your one now.",
      mediaUrls: [
        'assets/post.png',
        'assets/post 2.png',
        'assets/post 3.png'
      ],
      mediaType: MediaType.image,
      comments: '16',
      reposts: '5',
      likes: '226',
      share: '2'),

    PostModel(
      avatarUrl: 'assets/charles.jpg',
      name: '@charles.here',
      isVerified: true,
      brandLogoUrl: 'assets/brand_colaps.jpg',
      username: '@ktnr23',
      time: '1d',
      text: "some of this year's app icons [3]\n\nLet's make your one now.",
      mediaUrls: [
        'assets/post.png',
        'assets/post 2.png',
        'assets/post 3.png'
      ],
      mediaType: MediaType.verticalVideo,
      comments: '16',
      reposts: '5',
      likes: '226',
      share: '2')
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: ListView.builder(
        itemCount: _posts.length,
        itemBuilder: (context, index){
          return PostCard(post: _posts[index]);
        }
      ),


      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        child: Icon(CupertinoIcons.add, color: AppColors.textPrimary, size: 28,),
        onPressed: (){}
      ),
    );
  }
}