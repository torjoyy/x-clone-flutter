import 'package:X/core/theme/app_colors.dart';
import 'package:X/core/theme/app_typography.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:X/models/post_model.dart';
import 'package:X/core/widgets/post_option_sheet.dart';


class PostCard extends StatelessWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.border)
        )
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //profile avatar section
          CircleAvatar(backgroundImage: AssetImage(post.avatarUrl), radius: 20),
          const SizedBox(width: 10),
          //post content section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(post.name, style: AppTypography.label, overflow: TextOverflow.ellipsis,),
                    ),
                    //verfication badge
                    if(post.isVerified)...[
                      SizedBox(width: 5,),
                      Icon(Icons.verified, color: AppColors.primary, size: 16,),
                    ],
                    //Brandlogo
                    if(post.brandLogoUrl != null)...[
                      SizedBox(width: 5,),
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(16),
                        child: Image.asset(post.brandLogoUrl!, width: 15, height: 15, fit: BoxFit.cover,),
                      ),
                    ],
                    SizedBox(width: 5,),
                    Text(
                      '${post.username} . ${post.time}',
                      style: AppTypography.caption.copyWith(color: AppColors.textPrimary),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: (){
                        showPostOptionsMenu(context, post.username);
                      },
                      child: Icon(Icons.more_vert, color: AppColors.textPrimary,),
                    )
                  ],
                ),

                //caption
                SizedBox(height: 5,),
                Text(post.text, style: AppTypography.caption.copyWith(color: AppColors.textPrimary),),
                SizedBox(height: 10,),

                //media type
                _buildMediaSection(),
                SizedBox(height: 12,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _actionButton(CupertinoIcons.chat_bubble, post.comments),
                    _actionButton(Icons.repeat, post.reposts),
                    _actionButton(Icons.favorite_border, post.likes),
                    _actionButton(Icons.ios_share, post.share),
                  ],
                )
              ],
            ),

            
            
          ),


        ],
      ),


    );
  }

//_buildmediasection
Widget _buildMediaSection(){
  //imagepost
  if(post.mediaType==MediaType.image){
    return SizedBox(
      height: 282,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => SizedBox(width: 8,),
        itemCount: post.mediaUrls.length,
        itemBuilder: (context, index){
          return ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(14),
            child: Image.asset(post.mediaUrls[index], height: 282, width: 182, fit: BoxFit.cover,),
            
          );
        },
      ),
    );
  }
  if(post.mediaType==MediaType.verticalVideo){
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(16),
      child: Stack(
        alignment: .center,
        children: [
          Image.asset(post.mediaUrls.first, width: double.infinity, height: 360, fit: BoxFit.cover,),
          _playIconOverlay("0:45"),

        ],
      ),
    );
  }
  return ClipRRect(
    borderRadius: BorderRadiusGeometry.circular(16),
    child: Stack(
      alignment: .center,
      children: [
        AspectRatio(
          aspectRatio: 16/9,
          child: Image.asset(post.mediaUrls.first, fit: BoxFit.cover,),
          ),
        _playIconOverlay("2:15"),
      ],
    ),
  );
}

//play iconoverlay
Widget _playIconOverlay(String duration){
  return Positioned(
        bottom: 10,
        left: 10,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.75),
            borderRadius: BorderRadius.circular(16)
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.play_arrow, color: AppColors.textPrimary,),
              SizedBox(width: 5,),
              Text(duration, style: AppTypography.caption.copyWith(color: AppColors.textPrimary),)
            ],
          )
        )
      );
  
   
}

//actionButton
Widget _actionButton(IconData icon, String count){
  return Row(
    children: [
      Icon(icon, color: AppColors.textSecondary, size: 18,),
      SizedBox(width: 10,),
      Text(count, style: AppTypography.caption,)
    ],
  );
}

}

